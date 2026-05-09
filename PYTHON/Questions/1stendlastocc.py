arr = list(map(int,input("enter numebrs").split()))
target = int(input("enter "))

first = -1
last = -1

for i in range(len(arr)):
    if arr[i] == target:
        if first == -1:
            first = i
        last = i

print(f"the first at index {first} and the last is at index {last}")