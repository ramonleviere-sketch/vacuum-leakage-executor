# Minimal runtime check for the executor's pinned Julia environment.

@assert VERSION == v"1.11.7"
@assert isapprox(sqrt(2.0)^2, 2.0; rtol=1e-14)

println("Julia $(VERSION) smoke test: PASS")
