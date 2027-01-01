```@meta
CurrentModule = NsightSystemsRecipes
```

# Plotting examples

```@contents
Pages = ["examples.md"]
Depth = 2:2
```

Use NsightSystems.jl to read the report and compute the rows.
NsightSystemsRecipes.jl provides the plotting functions. The examples
use Plots.jl to display the figures and save them to PDF.

## Choosing a plot

| Question | Required data in an export | Plot | Computed input |
| :--- | :--- | :--- | :--- |
| Which kernels and copies overlap? | CUDA kernels, memory copies, or memory sets | [`gputimelineplot`](@ref) | `gpu_trace(report)` |
| When did each CPU run a non-idle thread? | `SCHED_EVENTS` | [`cpuutilplot`](@ref) | `cpu_utilization(report)` |
| How often was a CUDA kernel running? | `CUPTI_ACTIVITY_KIND_KERNEL` | [`gputimeutilplot`](@ref) | `gpu_time_utilization(report)` |
| What did the GPU hardware counters measure? | `GPU_METRICS` and metric names, usually from `TARGET_INFO_GPU_METRICS` | [`gpuutilplot`](@ref) | `gpu_utilization(report)` |

Each function accepts a `Report` or the corresponding result in the
last column. With a report, specify `bins` and `window` in the utilization
plot call. With computed rows, set them in the analysis call. The plots
convert busy fractions such as `0.25` to 25%. Hardware samples are already
percentages.

Run each section independently. The first three use in-memory tables.
The last uses a SQLite export from your own capture.

## Overlapping CUDA kernels

We first load a formatted GPU trace. The first operation copies data
from the host to the device. Two kernels then run on different streams.
A second copy transfers the result back to the host.

```@example timeline
using NsightSystems, NsightSystemsRecipes, Plots
using Unitful: μs

gpu = load_trace([
    (Start="0 us",   Duration="55 us",  Device="GPU (0)", Ctx=1, Strm=1, Name="[CUDA memcpy HtoD]"),
    (Start="55 us",  Duration="120 us", Device="GPU (0)", Ctx=1, Strm=1, Name="stencil"),
    (Start="100 us", Duration="90 us",  Device="GPU (0)", Ctx=1, Strm=2, Name="init"),
    (Start="190 us", Duration="25 us",  Device="GPU (0)", Ctx=1, Strm=1, Name="[CUDA memcpy DtoH]"),
]; pid=22)
gputimelineplot(gpu)
```

The two kernels overlap from 100 μs to 175 μs. Let us compare the sum of
their durations with the time during which at least one kernel ran.

```@repl timeline
summary = gpu_summary(gpu);
get_total_time(summary, CUDA_KERNEL)
get_total_time(summary, MEMORY_OPER)
busy = only(gpu_time_utilization(gpu; bins=1));
busy.busy_time
busy.utilization
```

The kernels account for 210 μs of work. They cover 135 μs of the 215 μs
trace, or about 62.8% of the elapsed time. To see where they ran, divide
the same interval into 43 bins of 5 μs each.

```@example timeline
@assert busy.busy_time == 135μs && busy.utilization ≈ 135 / 215 # hide
gputimeutilplot(gpu; bins=43)
```

To examine a shorter interval, use a pair of Unitful quantities. The
following commands save a figure with the first 50 μs and the last
15 μs of the trace omitted.

```julia
p = gputimelineplot(gpu; window=(50μs, 200μs), size=(1000, 300))
savefig(p, "timeline.pdf")
```

The time axis starts at the beginning of the selected window. In the
saved figure, zero corresponds to 50 μs in the original trace.
The timeline gives each stream a separate row. Overlapping operations
on the same stream occupy additional rows. On a backend that supports
hover labels, you can inspect the names of short operations as well.

## CPU scheduling

We have four scheduling transitions on CPU 2. The first thread runs
for 4 μs. The idle thread, whose thread ID is zero, then runs for 6 μs.
The recording contains no further scheduling information.

```@example cpu
using NsightSystems, NsightSystemsRecipes, Plots
using Unitful: μs
switches = [
    (start=0,     cpu=2, isSchedIn=1, globalTid=3),
    (start=4000,  cpu=2, isSchedIn=0, globalTid=3),
    (start=4000,  cpu=2, isSchedIn=1, globalTid=0),
    (start=10000, cpu=2, isSchedIn=0, globalTid=0),
];
report = Report((SCHED_EVENTS=switches,));
cpu = cpu_utilization(report; bins=3, window=(0μs, 15μs));
@assert isequal(getproperty.(cpu, :utilization), [0.8, 0.0, missing]) # hide
cpuutilplot(cpu)
```

In the first 5 μs, the CPU was busy for 4 μs, so its utilization was 80%.
The second bin was entirely idle. The third bin has no observations.
The plot leaves the last interval blank. With several logical CPUs,
[`cpuutilplot`](@ref) produces a heat map with one row per CPU.

## Sampled GPU counters

A GPU can be active for most of a time interval even if relatively few
streaming multiprocessors (SMs) are active. We can compare the two
hardware counters when both were recorded.

```@example metrics
using NsightSystems, NsightSystemsRecipes, Plots
using Unitful: μs
names = [
    (typeId=0, metricId=2, metricName="GPU Active [Throughput %]"),
    (typeId=0, metricId=10, metricName="SMs Active [Throughput %]"),
];
samples = [
    (timestamp=t, typeId=0, metricId=id, value=value)
    for (t, id, value) in [
        (1000, 2, 90), (1000, 10, 10),
        (2000, 2, 98), (2000, 10, 20),
        (3000, 2, 80), (3000, 10, 60),
        (4000, 2, 88), (4000, 10, 70),
    ]
];
report = Report((GPU_METRICS=samples, TARGET_INFO_GPU_METRICS=names));
metrics = gpu_metrics(report);
usage = gpu_utilization(metrics; bins=2, window=(0μs, 4μs));
@assert first(usage).gpu_active == 94 && first(usage).sm_active == 15 # hide
gpuutilplot(usage)
```

The first bin includes the samples at 1 μs and 2 μs. Their mean values
are 94% for GPU Active and 15% for SMs Active. The heat map shows one
row for each sampled counter.

A kernel timeline can show continuous activity across this interval
without revealing the difference between these two counters.

## Comparing CPU and GPU activity in a capture

If your export contains both scheduler and CUDA kernel events, choose
a window inside the capture. The following example uses 120 bins of
0.5 ms each. Passing the same window to both analyses aligns their
time axes.

```julia
using NsightSystems, NsightSystemsRecipes, Plots, SQLite
using Unitful: ms

report = Report("capture.sqlite")
span = (20ms, 80ms)
cpu = cpu_utilization(report; bins=120, window=span)
gpu = gpu_time_utilization(report; bins=120, window=span)
p = plot(cpuutilplot(cpu), gputimeutilplot(gpu);
         layout=(2, 1), link=:x, size=(980, 650))
savefig(p, "activity.pdf")
```
