
#! 1. Basic function Syntax
#! Problem : Write a function to calculate and retrun sqaure of number



def squ_num(n): # n is varaible 
    return n * n

num = int(input("enter the number "))
print(squ_num(num))


# ---------------------------------
#! 2. Function with multiple params
#! create a func taking two number as parameter ad return their sum 

def add(n,m):
    return n+m

num1 = int(input("enter num 1 "))
num2 = int(input("enter num 2 "))
print(add(num1 , num2))

# ----------------------------------------
#! 3. Polymrphism in functions
#! func to multiply two num , but can also accept and multiply strings.

# def multiply(a,b):
#     try:
#         # try converting both to num
#         a = float(a)
#         b = float(b)
#         return a*b
#     except:
#         #  if not num treat as string
#         return a * int(b)
        
# num1 = input("enter num 1 ")
# num2 = input("enter num 2 ")
# print(multiply(num1 , num2))

# ---------------------------------------------
#! 4. function returning multiple values
#! create a fnction that retur both area and circumfence of a circle given its radius
# import math

# def operation(r):
#     area = round(r*r*math.pi,2)
#     circumfence = round(2*math.pi*r,2)
#     return area , circumfence

# radius = int(input("enter radius "))
# a , c = operation(radius)

# print("AREA is ", a, "circumferance is ", c )

# --------------------------------------------
#! default parameter value
# def greet_user(name="USER"):
#     return "hello, " + name + " !"

# print(greet_user())

# --------------------
#! LAMBDA FUNCTION
# cube  = lambda x: x ** 3
# n = int(input("enter number "))
# print(cube(n))

# ------------------------------------------
#! Funtion with *args
#! PRoblem : Write a function that takes variable number of arguments and return their sum 

# def sum_all(*args): # * laga ke kuch bhi likh sakte *chai or else but * needed  but mainly to use *args 
#     # print(*args) # 45 54
#     # print(args) #(45, 54)
#     # for i in args:
#         # print(i*2) #90 108

#     return sum(args)

# print(sum_all(45,54))
# # print(sum_all(45,54,55,351468,665))
# # print(sum_all(45,54,55,351468,665,5134634685))

# ----------------------------------
#! Function with **kwargs
#! Problem : Write a function that takes variable number of keyword arguments and print them in the format "key: value"

# def print_kwargs(**kwargs):
#     for key, value in kwargs.items():
#         print(f"{key}: {value}")

# -----------------------------------
#! Generator function with yield
#! Problem: Write a generator function that yields even numbers up to specified limit

def even_genrator(limit):
    # li = []
    for i in range(2,limit+1,2):
        # li.append(i) 
        # # but mujhe list ki form to nahi chaiye thi muje to numbers chaiye bssb
    # return li
        # return i
        #  # ye keval 2 dega bss or func ed hoga 
        
        yield i
        
        #? yield bhi valu return karta hai par memory mai us function ko rakhta hai or function ki state ko bhi rkaha hai 

# print(even_genrator(10)) 

for num in even_genrator(10):
    print(num)



