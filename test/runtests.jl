using NsightSystems
using NsightSystemsRecipes
using RecipesBase: apply_recipe
using Tables
using Unitful: ns
using Test

@testset "NsightSystemsRecipes.jl" begin
    @testset "Plotting API" begin
        for plot in (gputimelineplot, cpuutilplot, gpuutilplot, gputimeutilplot)
            for name in (nameof(plot), Symbol(nameof(plot), "!"))
                @test name in names(NsightSystemsRecipes)
                @test !isdefined(NsightSystems, name)
            end
        end
    end
    include("timeline.jl")
    include("utilization.jl")
end
