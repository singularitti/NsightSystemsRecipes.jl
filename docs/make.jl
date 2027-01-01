using NsightSystemsRecipes
using Documenter

DocMeta.setdocmeta!(NsightSystemsRecipes, :DocTestSetup, :(using NsightSystemsRecipes); recursive=true)

makedocs(;
    modules=[NsightSystemsRecipes],
    sitename="NsightSystemsRecipes.jl",
    format=Documenter.HTML(;
        prettyurls=get(ENV, "CI", "false") == "true",
        canonical="https://singularitti.github.io/NsightSystemsRecipes.jl",
        edit_link="main",
    ),
    pages=[
        "Home" => "index.md",
        "Manual" => [
            "Installation Guide" => "man/installation.md",
            "Troubleshooting" => "man/troubleshooting.md",
        ],
        "Reference" => ["Public API" => "lib/public.md", "Internals" => "lib/internals.md"],
        "Developer Docs" => [
            "Contributing" => "developers/contributing.md",
            "Style Guide" => "developers/style-guide.md",
            "Design Principles" => "developers/design-principles.md",
        ],
    ],
)

deploydocs(; repo="github.com/singularitti/NsightSystemsRecipes.jl", devbranch="main")
