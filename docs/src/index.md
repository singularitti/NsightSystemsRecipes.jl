```@meta
CurrentModule = NsightSystemsRecipes
```

# NsightSystemsRecipes

Documentation for [NsightSystemsRecipes](https://github.com/singularitti/NsightSystemsRecipes.jl).

See the [Index](@ref main-index) for the complete list of documented functions
and types.

The code, which is [hosted on GitHub](https://github.com/singularitti/NsightSystemsRecipes.jl), is tested
using various continuous integration services for its validity.

This repository was created and is maintained by
[@singularitti](https://github.com/singularitti). Contributions are welcome.

## Package features

Which CUDA kernels ran at the same time? How much of each interval did
they occupy? [NsightSystems.jl](https://github.com/singularitti/NsightSystems.jl) reads
exports and computes the activity tables. NsightSystemsRecipes.jl turns
them into timelines, step plots and heat maps.

- [Choosing a plot](@ref) connects each question to the required tables.
- [Plotting examples](@ref) shows how to plot overlapping kernels,
  CPU activity and sampled GPU counters, then save a figure.
- [Public API](@ref) lists the plotting functions and their `!` variants.

## Installation

See the [Installation Guide](@ref) to install both packages and Plots.jl.
Load them together before running the examples.

```julia
using NsightSystems, NsightSystemsRecipes, Plots
```

## Documentation

- [**STABLE**](https://singularitti.github.io/NsightSystemsRecipes.jl/stable) — **documentation of the most recently tagged version.**
- [**DEV**](https://singularitti.github.io/NsightSystemsRecipes.jl/dev) — _documentation of the in-development version._

## Project status

The package is developed for and tested on Linux, macOS, and Windows.

## Questions and contributions

You can post usage questions on
[our discussion page](https://github.com/singularitti/NsightSystemsRecipes.jl/discussions).

We welcome contributions, feature requests, and suggestions. If you encounter any problems,
please open an [issue](https://github.com/singularitti/NsightSystemsRecipes.jl/issues).
The [Contributing](@ref) page has
a few guidelines that should be followed when opening pull requests and contributing code.

## Manual outline

```@contents
Pages = [
    "man/installation.md",
    "man/examples.md",
    "man/troubleshooting.md",
    "developers/contributing.md",
    "developers/style-guide.md",
    "developers/design-principles.md",
]
Depth = 3
```

## Library outline

```@contents
Pages = ["lib/public.md", "lib/internals.md"]
```

### [Index](@id main-index)

```@index
Pages = ["lib/public.md"]
```
