using NsightSystemsRecipes: CpuUtilPlot, GpuUtilPlot, GpuTimeUtilPlot

function utilization_recipe(T, source; kwargs...)
    return only(apply_recipe(Dict{Symbol,Any}(kwargs), T((source,))))
end

@testset "Utilization recipes" begin
    switches = [
        (start=0, cpu=2, isSchedIn=1, globalTid=3),
        (start=4, cpu=2, isSchedIn=0, globalTid=3),
        (start=4, cpu=2, isSchedIn=1, globalTid=0),
        (start=10, cpu=2, isSchedIn=0, globalTid=0),
    ]
    source = Report((; SCHED_EVENTS=switches))
    cpu = utilization_recipe(CpuUtilPlot, source; bins=3, window=(0ns, 15ns))
    @test cpu.plotattributes[:seriestype] == :path
    @test occursin("CPU 2", cpu.plotattributes[:title])
    @test cpu.args[1] == [0, 5, 5, 10, 10, 15]
    @test isequal(cpu.args[2], [80, 80, 0, 0, NaN, NaN])
    @test !haskey(cpu.plotattributes, :window)
    @test !haskey(cpu.plotattributes, :bins)
    push!(switches, (start=1, cpu=10, isSchedIn=1, globalTid=4))
    push!(switches, (start=10, cpu=10, isSchedIn=0, globalTid=4))
    rows = cpu_utilization(source; bins=2)
    heatmap = utilization_recipe(CpuUtilPlot, rows)
    @test heatmap.plotattributes[:seriestype] == :heatmap
    @test last(heatmap.plotattributes[:yticks]) == ["CPU 2", "CPU 10"]
    @test heatmap.args[3] == [80 0; 80 100]
    @test_throws ArgumentError utilization_recipe(CpuUtilPlot, rows; bins=1)

    # Keep fractional bins distinct even when the absolute timestamps exceed 2^53 ns.
    t = Int64(1) << 54
    thread = (Int64(1) << 48) | (Int64(2) << 24) | 3
    events = [
        (start=t, cpu=0, isSchedIn=1, globalTid=thread),
        (start=t + 1, cpu=0, isSchedIn=0, globalTid=thread),
    ]
    precise = cpu_utilization(Report((; SCHED_EVENTS=events)); bins=4)
    steps = utilization_recipe(CpuUtilPlot, precise)
    @test steps.args[1] == [0, 0.25, 0.25, 0.5, 0.5, 0.75, 0.75, 1]
    @test steps.plotattributes[:xlims] == (0, 1.0)

    hardware = Report((;
        GPU_METRICS=[
            (timestamp=0, gpuId=0, metricName="SM Active", value=10.0),
            (timestamp=10, gpuId=0, metricName="SM Active", value=50.0),
            (timestamp=10, gpuId=0, metricName="DRAM Read", value=80.0),
        ],
    ))
    metrics = utilization_recipe(GpuUtilPlot, hardware; bins=2)
    @test metrics.plotattributes[:clims] == (0, 100)
    @test last(metrics.plotattributes[:yticks]) ==
        ["GPU 0 · SM active", "GPU 0 · DRAM read"]
    @test isequal(metrics.args[3], [10 50; NaN 80])
    single = utilization_recipe(GpuUtilPlot, hardware; bins=1, window=(0ns, 1ns))
    @test occursin("SM active", single.plotattributes[:title])
    @test single.plotattributes[:ylabel] == "Utilization (%)"
    @test single.args[2] == [10, 10]
    @test_throws ArgumentError utilization_recipe(GpuUtilPlot, source)

    kernels = Report((;
        StringIds=[(id=1, value="work")],
        CUPTI_ACTIVITY_KIND_KERNEL=[(; start=3, :end => 9, shortName=1, deviceId=0)],
    ))
    times = utilization_recipe(GpuTimeUtilPlot, kernels; bins=2, window=(0ns, 10ns))
    @test times.args[2] == [40, 40, 80, 80]
    @test times.plotattributes[:ylims] == (0, 100)
end
