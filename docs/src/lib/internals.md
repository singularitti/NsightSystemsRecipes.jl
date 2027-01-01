# Internals

RecipesBase generates a plotting function and its `!` variant from
each `@userplot` declaration. The timeline recipe groups events by
process, device, context and stream. It separates overlapping events
within one stream and groups the bars by operation category.

The utilization recipes share a time axis. A single series uses a step
plot. Multiple rows use a heat map with one row per CPU, process and
device, or hardware counter. Missing samples become gaps.

The tests call `RecipesBase.apply_recipe` to inspect series data and
attributes without a rendering backend. The [Plotting examples](@ref)
exercise the public functions with Plots.jl.

```@autodocs
Modules = [NsightSystemsRecipes]
Public = false
```
