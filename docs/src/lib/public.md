```@meta
CurrentModule = NsightSystemsRecipes
```

# Public API

```@index
Pages = ["public.md"]
```

Load both packages with a RecipesBase-compatible plotting package.

```julia
using NsightSystems, NsightSystemsRecipes, Plots
```

Pass a report or a computed result from NsightSystems.jl. Use the `!`
form to add series to an existing plot, e.g. `gputimelineplot!(p, trace)`.
See [Choosing a plot](@ref) for the input tables and return values of
the corresponding analyses.

## GPU timeline

```@autodocs
Modules = [NsightSystemsRecipes]
Private = false
Pages = ["timeline.jl"]
```

## CPU and GPU utilization

```@autodocs
Modules = [NsightSystemsRecipes]
Private = false
Pages = ["utilization.jl"]
```
