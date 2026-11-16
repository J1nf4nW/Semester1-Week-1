# See README.md for instructions on what to do this program

import random

random.seed(4)
# random.seed() has a consistent formula such that you would only need one input to create a "random" list of integers
num1 = random.randint(1, 100)
num2 = random.randint(1, 100)
num3 = random.randint(1, 100)
# random.randint() outputs a list of numbers between the given range
print(num1, num2, num3)
