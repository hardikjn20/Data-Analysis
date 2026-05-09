arr = list(map(int,input().split()))

for num in arr:
    if arr.count(num) > len(arr) // 2:
        print("the umber is ",  num)
        break
else:
    print(-1)