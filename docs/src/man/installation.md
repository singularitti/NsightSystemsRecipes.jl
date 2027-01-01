# Installation Guide

```@contents
Pages = ["installation.md"]
Depth = 2:3
```

Here are the installation instructions for the package
[NsightSystemsRecipes](https://github.com/singularitti/NsightSystemsRecipes.jl).
If you have trouble installing it, please refer to our [Troubleshooting](@ref) page
for more information.

## Install Julia

First, you should install [Julia](https://julialang.org/). We recommend downloading it from
[its official website](https://julialang.org/downloads/).
The recommended way is to use the version manager
[Juliaup](https://github.com/JuliaLang/juliaup).

On Unix-like systems, install the latest Julia version by running this in your terminal:

```bash
curl -fsSL https://install.julialang.org | sh
```

On Windows, run

```bash
winget install julia -s msstore
```

Once installed, `julia` will be available via the command line interface. This will install
the Juliaup installation manager, which will automatically install Julia and help keep it up
to date. The command `juliaup` is also installed. To install different Julia versions, see
`juliaup --help`.
There is a [short video introduction to Juliaup](https://youtu.be/14zfdbzq5BM)
made by its authors.

Please follow the detailed instructions on its website if you have to
[build Julia from source](https://docs.julialang.org/en/v1/devdocs/build/build/).
Some computing centers may have Julia preinstalled. Please contact your administrator for
more information in that case.
Additional information can be found here:
[how to set up Julia on HPC systems](https://juliahpc.github.io/).

If you have [Homebrew](https://brew.sh) installed,
[open `Terminal.app`](https://support.apple.com/guide/terminal/open-or-quit-terminal-apd5265185d-f365-44cb-8b09-71a064a42125/mac)
and type

```bash
brew install julia
```

to install it as a [formula](https://docs.brew.sh/Formula-Cookbook).

If you are also using [macOS](https://en.wikipedia.org/wiki/MacOS) and want to install it as
a prebuilt binary app, use the [`julia-app` cask](https://formulae.brew.sh/cask/julia-app).
The following command uses its former name:

```bash
brew install --cask julia
```

### Which version should I pick?

NsightSystemsRecipes requires Julia 1.10.10 or later. You can install the
current stable release or a supported long-term support (LTS) release.

- The current stable release is the latest release of Julia. It has access to
  newer features and may be faster.
- The long-term support release is an older version of Julia that has
  continued to receive bug and security fixes. However, it may not have the
  latest features or performance improvements.

Most users should install the 'Current stable release' and update their Julia version
whenever a new version is released. Julia aims to keep its public API compatible
across releases within the same major version.

Users in restricted software environments, where enterprise IT controls software
installations, may benefit from installing the long-term support release to reduce the
frequency of updates.

For the Julia versions supported by NsightSystemsRecipes, see the `[compat]` section of
[`Project.toml`](https://github.com/singularitti/NsightSystemsRecipes.jl/blob/main/Project.toml).

Julia supports multiple operating systems and CPU architectures. Check
[this table](https://julialang.org/downloads/support/#supported_platforms) to see if it can be
installed on your machine. For Mac computers with M-series processors, use the
native Apple silicon version of Julia.

## Install both packages

Start Julia with `julia --project=.` in your working directory. Press `]`
to enter the package manager. To install the development versions from
GitHub, add both repositories in one command.

```julia-repl
pkg> add https://github.com/singularitti/NsightSystems.jl https://github.com/singularitti/NsightSystemsRecipes.jl Plots
```

For local checkouts, run the following instead from the parent directory
of `NsightSystems` and `NsightSystemsRecipes`.

```julia-repl
pkg> develop ./NsightSystems ./NsightSystemsRecipes
pkg> add Plots
```

Add `Unitful` for the time windows in [Plotting examples](@ref).
Add `SQLite` if you plan to read SQLite exports.

```julia-repl
pkg> add Unitful SQLite
```

Press Backspace to return to the Julia REPL. Load NsightSystems.jl for
analysis, NsightSystemsRecipes.jl for the recipes and Plots.jl for rendering.

```julia
using NsightSystems, NsightSystemsRecipes, Plots
```

## Update the package

Please [watch](https://docs.github.com/en/account-and-profile/managing-subscriptions-and-notifications-on-github/setting-up-notifications/configuring-notifications#configuring-your-watch-settings-for-an-individual-repository)
our [GitHub repository](https://github.com/singularitti/NsightSystemsRecipes.jl)
for new releases.
Once we release a new version, you can update NsightSystemsRecipes by typing

```@repl
using Pkg
Pkg.update("NsightSystemsRecipes")
Pkg.gc()
```

in the Julia REPL.

## Uninstall and then reinstall the package

Errors may occur if the package is improperly installed.
In this case, you may want to uninstall and reinstall the package. Here is how to do that:

1. To uninstall, in a Julia session, run

   ```julia-repl
   julia> using Pkg

   julia> Pkg.rm("NsightSystemsRecipes")

   julia> Pkg.gc()
   ```

2. Press `Ctrl+D` to quit the current session. Start a new Julia session and
   reinstall NsightSystemsRecipes.
