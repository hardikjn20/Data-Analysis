
#! WHILE LOOP QUESTION

# n = int(input(" enter number "))
# a = 1
# while n >= a:
#     print(n)
#     n -= 1


# n = int(input("enetr number"))
# while n > 0:
#     print(n % 10)
#     n = n//10


n = int(input("enetr number"))
# print(n[::-1]) 

rev = 0
while n > 0:
    rev = (rev * 10) + (n % 10)
    n = n//10

print(rev)

