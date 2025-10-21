using JuMP, HiGHS

m = Model(HiGHS.Optimizer)

@variable(m, x1, Bin)
@variable(m, x2, Bin)
@variable(m, x3, Bin)
@variable(m, x4, Bin)
@variable(m, x5, Bin)

@objective(m, Max, 10*x1 + 9*x2 + 11*x3 + 3*x4 + 6*x5)
@constraint(m, 5*x1 + 6*x2 + 3*x3 + 2*x4 + 7*x5 <= 14)

optimize!(m)

println("Optimal solution:")
println("x1 = ", value(x1))
println("x2 = ", value(x2))
println("x3 = ", value(x3))
println("x4 = ", value(x4))
println("x5 = ", value(x5))
println(objective_value(m))