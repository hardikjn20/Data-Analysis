#                             TODO ==> condtionals problems

# ! 1) Age group Categorization
# ! Classify a person's age group: Child (< 13), Teenager (13-19), Adult (20-59), Senior (60+).
# age  = int(input("enter the age"))
# if age < 1:
#     print("not a valid age ")
# elif age < 13 and age > 0:
#     print("Child")
# elif age < 20:
#     print("teenager")
# elif age < 60:
#     print("adult")
# else:
#     print("senior")

# -----------------------------------------
# ! 2) Movie Tciket pricing
# ! Problem: Movie tickets are priced based on age: $12 for adults (18 and over), $8 for children. Everyone gets a $2 discount on Wednesday.
# age = int(input("enter the age "))
# day = input("enter day")
# price = 12 if age >= 18  else 8 if age > 0 else "invalid age"

# price = price - 2 if day == "wednesday" and price != "invalid age" else price 
# print(price)

# ----------------------------------------------
# ! 3) Grade Calculator
# ! Problem: Assign a letter grade based on a student's score: A (90-100), B (80-89), C (70-79), D (60-69), F (below 60).
# marks = int(input("enter your marks "))
# if marks < 0 or marks > 100:
#     print("invalid makrs")
#     exit()
# else:
#     if marks >= 90 :
#         grade = "A"
#     elif marks >= 80:
#         grade = "B"
#     elif marks >= 70:
#         grade = "C"
#     elif marks >= 60:
#         grade = "D"
#     elif marks < 60:
#         grade = "F"

# print("grade" , grade)

# ----------------------------------------------
# ! 4. Fruit Ripeness Checker
# ! Problem: Determine if a fruit is ripe, overripe, or unripe based on its color. (e.g., Banana: Green - Unripe, Yellow - Ripe, Brown - Overripe)
# fruit = input("enter your fruit")
# color = input("enter the color").lower()  # Fixed: added input()
# if color == "green":
#     condition = "Unripe"
# elif color == "yellow":
#     condition = "Ripe"
# elif color == "brown":
#     condition = "Overripe"
# else:
#     print("the fruit got spoiled")

# print(f"the condition : {condition} of fruit {fruit} ")

# ----------------------------








