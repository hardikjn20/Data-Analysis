chai = list(map(int,input("Enter numbers ").split()))

for i in range(len(chai)):
    left = sum(chai[:i])
    right = sum(chai[i+1:])

    if left == right :
        print("the equilibrium_index is " , i)
        break
else:
    print(-1)

