import random

n = int(input("Enter the amount of random numbers wanted:"))
# Get user to input how many random numbers they want
with open("random.txt", "w") as f:
  for i in range (n):
    num_n = random.randint(1,100)
    f.write(str(num_n) + "\n")

# Generate this many random numbers

# Write the random numbers to a file named random.txt, one number per line
