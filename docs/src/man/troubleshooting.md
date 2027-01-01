# Troubleshooting

```@contents
Pages = ["troubleshooting.md"]
Depth = 2:2
```

This page lists possible errors you may encounter and provides tips on how to fix them.
If you have any questions about how to use this code, feel free to
[discuss them with us](https://github.com/singularitti/NsightSystemsRecipes.jl/discussions).

If you have additional tips, please either
[report an issue](https://github.com/singularitti/NsightSystemsRecipes.jl/issues/new) or
[submit a pull request](https://github.com/singularitti/NsightSystemsRecipes.jl/compare) with suggestions.

## A plotting function is undefined

Load the report reader, the recipes and a plotting package together.

```julia
using NsightSystems, NsightSystemsRecipes, Plots
```

If Julia reports conflicting exports, check that both packages are up
to date. Earlier development versions of NsightSystems.jl defined the
plotting functions themselves. Restart Julia after switching versions.

## A capture has no timeline

Export a native `.nsys-rep` or `.qdrep` capture to SQLite first. Load
SQLite.jl before opening the file with `Report("capture.sqlite")`.
Inspect `propertynames(report.tables)` to see which activities were
recorded. Check that `gpu_trace(report)` contains an operation of positive
duration in the chosen `window`. See [Choosing a plot](@ref).

## The GPU utilization plot is empty

First try `samples = gpu_metrics(report)`. If `samples` is empty, there
are no resolved hardware samples. You can still use [`gputimeutilplot`](@ref)
when the report contains CUDA kernels.

If you have samples, use `unique(r.metric for r in samples)` to inspect
the recorded names. [`gpuutilplot`](@ref) displays a subset of counters.
Check that the selected time window includes samples for those counters.
To obtain statistics for every counter, use `gpu_metric_summary(report)`.

## The plot has blank intervals

An empty interval may indicate a gap in the recording. For CPU activity,
compare `observed_time` with `duration`. For hardware counters, choose fewer
bins if the sampling interval is longer than the bin width. See
[CPU scheduling](@ref).

When you pass computed rows to a plot, choose `bins` and `window` in the
analysis call. For example, the following calls use the same bins.

```julia
using NsightSystems, NsightSystemsRecipes, Plots

cpuutilplot(report; bins=50)
cpu = cpu_utilization(report; bins=50)
cpuutilplot(cpu)
```

## Cannot find the Julia executable

Ensure that Julia is installed in your environment. Please download the latest
[stable version](https://julialang.org/downloads/manual-downloads/#current_stable_release) for your platform.
We recommend using [Juliaup](https://github.com/JuliaLang/juliaup).

If you prefer not to install Juliaup, download the corresponding binaries instead.
Add the directory containing the Julia executable to your
[`$PATH` environment variable](https://en.wikipedia.org/wiki/PATH_(variable))
or create a symbolic link to the executable in a directory already on `$PATH`.

On clusters like
[Comet](https://www.sdsc.edu/news/2021/PR20210419_water_cycle.html)
or [Expanse](https://www.sdsc.edu/services/hpc/expanse/index.html),
check whether Julia is installed as a module. If the module is named `julia`,
run `module load julia` to use it. If Julia is unavailable, you should either
install it yourself or contact your system administrator.

See [Installation Guide](@ref) for more information.

## Julia starts slowly

First, we recommend downloading the latest version of Julia using Juliaup. Usually, the
latest version has the best performance.

For simple, one-time tasks in Julia, you can start the Julia REPL with

```bash
julia --compile=min
```

to minimize compilation or

```bash
julia --optimize=0
```

to minimize optimizations. Or you could make a system image and run with

```bash
julia --sysimage custom-image.so
```

See [Fredrik Ekre's talk](https://youtu.be/IuwxE3m0_QQ?t=313) for details.
