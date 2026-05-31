
# ! Count Positive numbers
# numbers = list(map(int,input("enter numbers").split()))
# count = sum(1 for num in numbers if num > 0)
# print(count)

# ! Sum of even numbers
# n = int(input("enter how many numbers you want "))
# sum_even = sum(i for i in range(1,n+1) if i % 2 == 0 )
# print(f"the sum is {sum_even} ")

# ! print table (skip when i equals 5)
# n = int(input("enter the num "))
# table = [n*i for i in range(1, 11) if i != 5]
# print(table,end='\n')

# Correct way: use conditional in list comprehension to exclude the case
# istake done by me: using continue in list comprehension format is NOT valid

# ------------------------------------------
# ! reverse string using loop
# input_str = input("eter the string ").lower()
# reverse = ""
# for char in input_str:
#     reverse = char + reverse

# print(reverse)

# -------------------------------------------
# ! factorial of a number
# number = int(input("enter number "))
# fact = 1
# for i in range(1,number+1):
#     fact*= i
# print(fact)

# --------------------------------------
# ! first non repeated char
# input_str = input("enter ")
# for ch in input_str:
#     if input_str.count(ch) == 1 :
#         print("first non repeated char" , ch)
#         break

# ----------------------------------------------
# ! prime number checker
# n = int(input("enter num "))
# is_prime = True
# if n < 2:
#     is_prime = False
# else:
#     for i in range(2, n):
#         if n % i == 0:
#             is_prime = False
#             break
# print("prime" if is_prime else "not prime")

# --------------------------------------
# ! list duplicate checker
# ls = list(input("enter ").split())
# unique = set()

# for item in ls:
#     if ls.count(item) > 1:
#         print("duplicate " , item)
#         break
#     unique.add(item)

#------------------------------------------
# ! exponential backof
# import time
# wait_time = 1
# max_retries = 5
# attempt = 1

# while attempt < max_retries:
#     print("attempt" , attempt,  "wait_time " , wait_time)
#     time.sleep(wait_time)
#     wait_time *= 2
#     attempt += 1
