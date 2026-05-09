
# ! 1) SUM OF DIGIT IN A STRING 
s = input("enter the strings ")
sum = sum(int(ch) for ch in s if ch.isdigit())
print("the sum of the digit in a string is", sum)
 
# -------------------------------------------------------------
# ! 2) Count Vowels and Consonants
s = input("enter the string").lower()
vowels = "aeiou"

v_count = sum(1 for ch in s if ch in vowels)
conso_count = sum(1 for ch in s if ch.isalpha() and ch not in vowels)
print(f"the count of vowels {v_count} and count of consonants is {conso_count}")

# -----------------------------------------------------------------
# ! 3) Factorial of a Number
n = int(input())
fact = 1
for i in range(1,n+1):
    fact *= i
print(fact)

# ------------------------------------------------------------------
# ! 4) CHECK FOR PALINDROME String
s = input().lower()
if s == s[::-1]:
    print("yes")
else:
    print("not a palindrom")

# ------------------------------------------------------------------
# ! 5) find the missing number 
arr = list(map(int, input("enter the number").split()))
n = len(arr)
expected_sum = ((n+1) * (n+2)) // 2
actual_sum = sum(arr)
mising_num = expected_sum - actual_sum
print("missing number is " , mising_num)

# ----------------------------------------------------------------------
# ! 6) longest word in a sentence 
