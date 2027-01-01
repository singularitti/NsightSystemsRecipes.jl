# Contributing

```@contents
Pages = ["contributing.md"]
Depth = 2:3
```

Welcome! This document explains some ways you can contribute to NsightSystemsRecipes.

## Code of conduct

This project and everyone participating in it are governed by the
[Contributor Covenant Code of Conduct](https://github.com/MineralsCloud/.github/blob/main/CODE_OF_CONDUCT.md).
By participating, you are expected to uphold this code.

## Join the community forum

First up, join the [community forum](https://github.com/singularitti/NsightSystemsRecipes.jl/discussions).

The forum is a good place to ask questions about how to use NsightSystemsRecipes. You can also
use the forum to discuss possible feature requests and bugs before raising a
GitHub issue (more on this below).

Aside from asking questions, the easiest way you can contribute to NsightSystemsRecipes is to
help answer questions on the forum!

## Improve the documentation

Chances are, if you asked (or answered) a question on the community forum, then
it is a sign that the [documentation](https://singularitti.github.io/NsightSystemsRecipes.jl/dev/) could be
improved. Moreover, since it is your question, you are probably the best-placed
person to improve it!

The docs are written in Markdown and are built using
[`Documenter.jl`](https://github.com/JuliaDocs/Documenter.jl).
You can find the source of all the docs
[here](https://github.com/singularitti/NsightSystemsRecipes.jl/tree/main/docs).

If your change is small (like fixing typos or correcting one or two sentences),
the easiest way to do this is via GitHub's online editor. (GitHub has
[help](https://help.github.com/articles/editing-files-in-another-user-s-repository/)
on how to do this.)

If your change is larger or touches multiple files, you will need to make the
change locally and then use Git to submit a
[pull request](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/about-pull-requests).
(See [Contribute code to NsightSystemsRecipes](@ref) below for more on this.)

## File a bug report

Another way to contribute to NsightSystemsRecipes is to file
[bug reports](https://github.com/singularitti/NsightSystemsRecipes.jl/issues/new).

If an issue template is provided, make sure you read the instructions
before posting.

!!! tip
    If you're unsure whether you have a real bug, post on the
    [community forum](https://github.com/singularitti/NsightSystemsRecipes.jl/discussions)
    first. Someone will either help you fix the problem or let you know the
    most appropriate place to open a bug report.

## Contribute code to NsightSystemsRecipes

Finally, you can also contribute code to NsightSystemsRecipes!

!!! warning
    If you do not have experience with Git, GitHub, and Julia development, the
    first steps can be a little daunting. However, there are lots of tutorials
    available online, including:
    - [GitHub](https://guides.github.com/activities/hello-world/)
    - [Git and GitHub](https://try.github.io/)
    - [Git](https://git-scm.com/book/en/v2)
    - [Julia package development](https://pkgdocs.julialang.org/v1/managing-packages/#developing)

Once you are familiar with Git and GitHub, the workflow for contributing code to
NsightSystemsRecipes is similar to the following:

### Step 1: decide what to work on

The first step is to find an [open issue](https://github.com/singularitti/NsightSystemsRecipes.jl/issues)
(or open a new one) for the problem you want to solve. Then, _before_ spending
too much time on it, discuss what you are planning to do in the issue to see if
other contributors are fine with your proposed changes. Getting feedback early can
improve code quality and avoid time spent writing code that does not get merged into
NsightSystemsRecipes.

!!! tip
    At this point, remember to be patient and polite; you may get a _lot_ of
    comments on your issue! However, do not be afraid! Comments mean that people are
    willing to help you improve the code that you are contributing to NsightSystemsRecipes.

### Step 2: fork NsightSystemsRecipes

Go to [https://github.com/singularitti/NsightSystemsRecipes.jl](https://github.com/singularitti/NsightSystemsRecipes.jl)
and click the "Fork" button in the top-right corner. This will create a copy of
NsightSystemsRecipes under your GitHub account.

### Step 3: install NsightSystemsRecipes locally

Follow the [Installation Guide](@ref) to put both packages in your project.
If your registry contains NsightSystemsRecipes, you can also develop it by name
after adding NsightSystems.

```@repl
using Pkg
Pkg.update()
Pkg.develop("NsightSystemsRecipes")
```

Then the package will be cloned to your local machine. On *nix systems, the default path is
`~/.julia/dev/NsightSystemsRecipes` unless you modify the
[`JULIA_DEPOT_PATH`](https://docs.julialang.org/en/v1/manual/environment-variables/#JULIA_DEPOT_PATH)
or [`JULIA_PKG_DEVDIR`](https://docs.julialang.org/en/v1/manual/environment-variables/#JULIA_PKG_DEVDIR)
environment variable. If you're on
Windows, this will be `C:\\Users\\<my_name>\\.julia\\dev\\NsightSystemsRecipes`.
In the following text, we will call it `PKGROOT`.

Keep the two checkouts side by side as `NsightSystems` and
`NsightSystemsRecipes`. The package and documentation projects use these
relative paths. Start Julia with `julia --project=.` from `PKGROOT`.
On Julia 1.10, or if your analysis checkout is elsewhere, specify its
location explicitly. For sibling checkouts, run

```julia
using Pkg
Pkg.develop(path="../NsightSystems")
```

Instantiate the project before running the tests.

```@repl
using Pkg
Pkg.instantiate()
```

### Step 4: check out a new branch

!!! note
    In the following, replace any instance of `GITHUB_ACCOUNT` with your GitHub
    username.

The next step is to check out a development branch. In a terminal (or command
prompt on Windows), run:

```bash
$ cd ~/.julia/dev/NsightSystemsRecipes

$ git remote add GITHUB_ACCOUNT https://github.com/GITHUB_ACCOUNT/NsightSystemsRecipes.jl.git

$ git checkout main

$ git pull

$ git checkout -b my_new_branch
```

### Step 5: make changes

Now make any changes to the source code inside the `~/.julia/dev/NsightSystemsRecipes`
directory.

Make sure you:

- Follow our [Style Guide](@ref) and [Run JuliaFormatter](@ref).
- Add tests and documentation for any changes or new features.

!!! tip
    When you change the source code, you will need to restart Julia for the
    changes to take effect. If this is a pain, install
    [`Revise.jl`](https://github.com/timholy/Revise.jl).

### Step 6a: test your code changes

To test that your changes work, run the NsightSystemsRecipes test suite by opening Julia and
running:

```julia-repl
julia> cd(joinpath(DEPOT_PATH[1], "dev", "NsightSystemsRecipes"))

julia> using Pkg

julia> Pkg.activate(".")
  Activating new project at `~/.julia/dev/NsightSystemsRecipes`

julia> Pkg.test()
```

!!! warning
    Running the tests might take a long time.

!!! tip
    If you are using `Revise.jl`, you can also run the tests by calling `include`:

    ```julia-repl
    include("test/runtests.jl")
    ```

    This can be faster if you want to re-run the tests multiple times.

### Step 6b: test your documentation changes

To test the documentation against both local checkouts, start Julia
and run the following commands from the recipes documentation directory.

```julia-repl
julia> cd(joinpath(DEPOT_PATH[1], "dev", "NsightSystemsRecipes", "docs"))

julia> using Pkg

julia> Pkg.activate(".")
  Activating new project at `~/.julia/dev/NsightSystemsRecipes/docs`

julia> Pkg.develop([Pkg.PackageSpec(path="../../NsightSystems"), Pkg.PackageSpec(path="..")])

julia> Pkg.instantiate()

julia> include("make.jl")
```

After a while, a folder `PKGROOT/docs/build` will appear. Open
`PKGROOT/docs/build/index.html` with your favorite browser, and have fun!

!!! warning
    Building the documentation might take a long time.

!!! tip
    If there's a problem with the tests that you don't know how to fix, don't
    worry. Continue to step 7, and one of the NsightSystemsRecipes contributors will comment
    on your pull request, telling you how to fix things.

### Step 7: make a pull request

Once you've made changes, you're ready to push the changes to GitHub. Run:

```bash
$ cd ~/.julia/dev/NsightSystemsRecipes

$ git add .

$ git commit -m "A descriptive message of the changes"

$ git push -u GITHUB_ACCOUNT my_new_branch
```

Then go to [our pull request page](https://github.com/singularitti/NsightSystemsRecipes.jl/pulls)
and follow the instructions that pop up to open a pull request.

### Step 8: respond to comments

At this point, remember to be patient and polite; you may get a _lot_ of
comments on your pull request! However, do not be afraid! A lot of comments
mean that people are willing to help you improve the code that you are
contributing to NsightSystemsRecipes.

To respond to the comments, go back to step 5, make any changes, test the
changes in step 6, and then make a new commit in step 7. Your PR will
automatically update.

### Step 9: cleaning up

Once the PR is merged, clean up your Git repository for the
next contribution!

```bash
$ cd ~/.julia/dev/NsightSystemsRecipes

$ git checkout main

$ git pull
```

!!! note
    If you have suggestions to improve this guide, please make a pull request!
    It's particularly helpful if you do this after your first pull request
    because you'll know all the parts that could be explained better.

Thanks for contributing to NsightSystemsRecipes!
