# Data Analyst Salary - Adjusting for Inflation
# # go to https://www.indeed.com/career/data-analyst/salaries - 
#       $84396 for US - Ohio about 10% lower than national average
# Starting Salary
#     S0 = 84396 - 0.10*84396
# Inflation = 2.7%  
#  (Source: https://usafacts.org/answers/what-is-the-current-inflation-rate/country/united-states/)
# What salary do you need to keep up with 2.7% inflation?

nationalSalary <- 84396

# Expected OHIO salary at time 0 (i.e., now)
s0 <- nationalSalary * 0.9

# Expected Ohio salary in 1 year with 2.7% inflation (time 1)
s1 <- s0*1.027

# Expected salary in 2 years
s2 <- s1*1.027
# Compute s2 WITHOUT first computing s1
s2 <- s0*1.027^2 # Exponent is number of years

# Expected salary in 10 years
s10 <- s0*1.027^10

# Sequence of starting salary over the next 40 years with inflation
seq(from=0, to=40, by=1)
0:40 # Exactly the same BUT this only works if increment is 1 year

# Compute starting salaries for next 40 years
years <- 0:40
salaries <- s0*1.027^years

###############################################################
## When does salary need to double to keep up with inflation?

# Double the starting salary
2*s0

# Comparing numbers in R
s0 > 75000
s0 > 80000
class(s0 > 75000) # "logical"

# Compare the salaries to double the starting
gtDouble <- salaries > 2*s0

# Doesn't really answer question - want a year
salaries[1]
salaries[11]
salaries[gtDouble] # All of the salaries greater than 152k - still not the answer

# Call years instead of salaries
# years and salaries are vectors of the same length
length(years)
length(salaries)
# Can subset years based on an expression from salaries
years[gtDouble] # ALL years where salary has doubled
(years[gtDouble])[1] # FIRST year where salary has doubled


## Code above only works with ORDERED years/salaries
set.seed(308)
years <- sample(0:40)
# Repeat previous code
salaries <- s0*1.027^years
gtDouble <- salaries > 2*s0
(years[gtDouble])[1] # wrong answer! first value is not necessarily the smallest
# Instead
min(years[gtDouble]) # correct answer again


# What if years and salaries were different lengths?
year <- 1:40
(year[gtDouble])[1] # wrong answer - NO ERROR OR WARNING

salaries > year

salaries * year



