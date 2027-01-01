# NsightSystemsRecipes

| **Documentation** | [![Stable](https://img.shields.io/badge/docs-stable-blue.svg)](https://singularitti.github.io/NsightSystemsRecipes.jl/stable/) [![Dev](https://img.shields.io/badge/docs-dev-blue.svg)](https://singularitti.github.io/NsightSystemsRecipes.jl/dev/)                                                                                                                                                                                                                                                                                                 |
| :---------------: | :------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Build Status**  | [![Build Status](https://github.com/singularitti/NsightSystemsRecipes.jl/actions/workflows/CI.yml/badge.svg?branch=main)](https://github.com/singularitti/NsightSystemsRecipes.jl/actions/workflows/CI.yml?query=branch%3Amain) [![Build Status](https://ci.appveyor.com/api/projects/status/github/singularitti/NsightSystemsRecipes.jl?svg=true)](https://ci.appveyor.com/project/singularitti/NsightSystemsRecipes-jl)                                                                                                                                      |
|   **Coverage**    | [![Codecov](https://codecov.io/gh/singularitti/NsightSystemsRecipes.jl/branch/main/graph/badge.svg)](https://codecov.io/gh/singularitti/NsightSystemsRecipes.jl) [![Coveralls](https://coveralls.io/repos/github/singularitti/NsightSystemsRecipes.jl/badge.svg?branch=main)](https://coveralls.io/github/singularitti/NsightSystemsRecipes.jl?branch=main)                                                                                                                                                                                            |
|    **Others**     | [![Code Style: Blue](https://img.shields.io/badge/code%20style-blue-4495d1.svg)](https://github.com/invenia/BlueStyle) [![ColPrac](https://img.shields.io/badge/ColPrac-Contributor%27s%20Guide-blueviolet)](https://github.com/SciML/ColPrac) [![License](https://img.shields.io/github/license/singularitti/NsightSystemsRecipes.jl)](https://github.com/singularitti/NsightSystemsRecipes.jl/blob/main/LICENSE)                                                                                                                           |

The code, which is [hosted on GitHub](https://github.com/singularitti/NsightSystemsRecipes.jl), is tested
using various continuous integration services for its validity.

This repository was created and is maintained by
[@singularitti](https://github.com/singularitti). Contributions are welcome.

## Package features

Plot CUDA timelines, CPU scheduling, kernel busy time and sampled GPU
counters from [NsightSystems.jl](https://github.com/singularitti/NsightSystems.jl). Load both packages
and use Plots.jl to render the figures. The plotting functions and their
`!` variants now come from NsightSystemsRecipes.jl.

```julia
using NsightSystems, NsightSystemsRecipes, Plots

trace = load_trace([
    (Start="0 us", Duration="55 us", Strm=1, Name="[CUDA memcpy HtoD]"),
    (Start="55 us", Duration="120 us", Strm=1, Name="stencil"),
    (Start="100 us", Duration="90 us", Strm=2, Name="init"),
])
gputimelineplot(trace)
```

For a SQLite export, choose a plot according to the data in the capture.

```julia
using NsightSystems, NsightSystemsRecipes, Plots, SQLite

report = Report("capture.sqlite")
gputimelineplot(report)          # CUDA kernels and memory operations
cpuutilplot(report; bins=100)    # CPU scheduling events
gpuutilplot(report; bins=100)    # Sampled GPU hardware counters
busy = gpu_time_utilization(report; bins=100)
gputimeutilplot(busy)            # Kernel busy time from computed rows
```

The [examples](docs/src/man/examples.md) show how to select a time
window, compare CPU and GPU activity, and save a PDF.

## Installation

In Julia's package manager, add both development versions together.

```julia-repl
pkg> add https://github.com/singularitti/NsightSystems.jl https://github.com/singularitti/NsightSystemsRecipes.jl Plots
```

Add `SQLite` to open SQLite exports and `Unitful` to specify time windows.
See the [installation guide](docs/src/man/installation.md) for local checkouts.

## Documentation

- [**STABLE**](https://singularitti.github.io/NsightSystemsRecipes.jl/stable/) — **documentation of the most recently tagged version.**
- [**DEV**](https://singularitti.github.io/NsightSystemsRecipes.jl/dev/) — _documentation of the in-development version._

## Project status

The package is developed for and tested on Linux, macOS, and Windows.

## Questions and contributions

You can post usage questions on
[our discussion page](https://github.com/singularitti/NsightSystemsRecipes.jl/discussions).

We welcome contributions, feature requests, and suggestions. If you encounter any problems,
please open an [issue](https://github.com/singularitti/NsightSystemsRecipes.jl/issues).
The [Contributing](docs/src/developers/contributing.md) page has
a few guidelines that should be followed when opening pull requests and contributing code.
