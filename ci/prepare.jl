using Pkg

# Keep the same sibling layout as the package and documentation projects.
# Julia 1.10 also needs the dependency in the manifest because it ignores [sources].
withenv("JULIA_PKG_DEVDIR" => dirname(dirname(@__DIR__))) do
    return Pkg.develop(; url="https://github.com/singularitti/NsightSystems.jl")
end
