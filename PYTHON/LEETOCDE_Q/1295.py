
#! FIND Number WITH EVEN NO OF DIGITS

def find_num(nums:list[int]):
    return sum(1 for i in nums if len(str(i)) % 2 == 0)

ip = [12,345,22,6,7896]

print(find_num(ip))


