arr = list(map(int,input("enter ").split()))
target = int(input("enter target "))

left = 0
right = len(arr) - 1

while left < right:

    current = arr[left] + arr[right]

    if current == target:
        print(arr[left],arr[right])
        break

    elif current < left:
        left += 1

    else:
        right -= 1
    
