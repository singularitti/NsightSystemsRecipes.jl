module NsightSystemsRecipes

using NsightSystems: Category, CUDA_KERNEL, Report, gpu_trace
using NsightSystems: CpuUtilization, GpuMetricUtilization, GpuUtilization
using NsightSystems: cpu_utilization, gpu_utilization, gpu_time_utilization
using NsightSystems: ID_MASK, _category
using RecipesBase: RecipesBase, @recipe, @series, @userplot
using Tables: Tables
using Unitful: ns, ustrip

include("timeline.jl")
include("utilization.jl")

end
