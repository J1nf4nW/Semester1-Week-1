import random

# Read names from a file

with open("names.txt") as infile:
    names = [ line.strip() for line in infile ]

n = int(input("Enter the amount of random names wanted:"))
names_picked = random.sample(names, n)
# Ask user to enter a number, then randomly choose that many names
# from the list, avoiding any duplicate choices
for name in names_picked:
    print(name)
# Display the chosen names, one per line

