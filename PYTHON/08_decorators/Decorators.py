
#? TIMING FUNCTION EXECUTION 
#! problme: Write a decorator that measures the time a function tkes to execute

# import time

# def timer(func):
#     def wrapper(*args, **kwargs):
#         start = time.time()
#         result = func(*args,**kwargs)
#         end = time.time()
#         print(f"{func.__name__} ran in {end-start} time")
#         return result
#     return wrapper

# @timer
# def example_function(n):
#     time.sleep(n)

# # example_function(2) 


# # --------------------------------------------
#? DEBUGGING FUNCTION CALL
#! Create a decorator to print the function name and the values of is arguments every time the function is called

# def debug(func):
#     def wrapper(*args,**kwargs):
#         args_value = ", ".join(str(arg) for arg in args)
#         kwargs_value = ", ".join(f"{k} = {v} " for k,v in kwargs.items())
#         print(f"calling: {func.__name__} with args {args_value} and  with kwargs {kwargs_value}")
#         return func(*args,**kwargs)
    
#     return wrapper

# @debug
# def hello():
#     print("hellllo")

# @debug
# def greet(name, greeting="Hello"):
#     print(f"{greeting}, {name}")

# hello()
# greet("chai")

# -----------------------------------------------------
#? CACHE RETURN VALUE
#! implement a decorator that caches the return value of a function , so that whe it's called with the same argumetns, the cached value is returned instead of re-executin the function


import time

def cache(func):
    cache_value = {}
    print(cache_value)
    def wrapper(*args):
        if args in cache_value:
            return cache_value[args]
        result = func(*args)
        cache_value[args] = result
        return result
    return wrapper

@cache
def long_running_function(a,b):
    time.sleep(4)
    return a+b

print(long_running_function(2,3))
print(long_running_function(4,5))