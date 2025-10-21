#             CAPACITY PLANNING
#
#                    |   A   |    B   |   Capacity
#                    |-------|--------|---------------
# Labour(hours)      |   1   |    2   |   Capasity 1
#                    |       |        |
# Machinery(hours)   |   2   |    1   |   Capasity 2
# -------------------|-------|--------|
# Profit             |   3   |    4   | 
#
# Capasity 1 + Capasity 2 = 600
#
# Optimal amount of sales to get *Maximum Profit*

using JuMP, HiGHS
m = Model(HiGHS.Optimizer)

@variable(m, xa >= 0) # Sales of A
@variable(m, xb >= 0) # Sales of B

@variable(m, xl >= 0) # Capasity of Labour
@variable(m, xm >= 0) # Capasity of Machinery

@objective(m, Max, 3*xa + 4*xb) # Profit

@constraint(m, 1*xl + 1*xm == 600) # Capasity
@constraint(m, 1*xa + 2*xb <= xl) # Labour
@constraint(m, 2*xa + 1*xb <= xm) # Machinery

optimize!(m)

println("Optimal solution:")
println("xa = ", value(xa))
println("xb = ", value(xb))
println("xl = ", value(xl))
println("xm = ", value(xm))
println(objective_value(m))
