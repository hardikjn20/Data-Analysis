
#! RUNNING SUM OF 1D ARRAY

def running_sum(nums:list[int]):
    if 1 <= len(nums) <= 1000:
        for i in range(1,len(nums)):
            nums[i] += nums[i-1]
    return nums

inp = [1,2,3,4]
result = running_sum(inp)

print(result)