'''
>>> tea_varity = ['Black' , "green" , "oolong" , 'White']
>>> tea_varity
['Black', 'green', 'oolong', 'White']       
>>> print(tea_varity)
['Black', 'green', 'oolong', 'White']       
>>> print(tea_varity[0])
Black
>>> print(tea_varity[-1])
White
>>> tea_varity[3] = 'herbal'
>>> print(tea_varity)
['Black', 'green', 'oolong', 'herbal']
>>> tea_varity[1:2] = "lemon" # like this it treat as an array each 
>>> print(tea_varity)        
['Black', 'l', 'e', 'm', 'o', 'n', 'oolong', 'herbal']
>>> tea_varity[1:2] =["lemon"] 
>>> print(tea_varity)
['Black', 'lemon', 'e', 'm', 'o', 'n', 'oolong', 'herbal']
>>> tea_varity = ["lemon" , "ginger" , "black" , "masala"]       
>>> print(tea_varity)
['lemon', 'ginger', 'black', 'masala']
>>> tea_varity[1:2] = ["oolong"] 
>>> print(tea_varity)
['lemon', 'oolong', 'black', 'masala']
>>> tea_varity[1:3] = ["elachi", "herbal"] 
>>> print(tea_varity)
['lemon', 'elachi', 'herbal', 'masala']
>>> tea_varity[1:1] = ["test"]   
>>> print(tea_varity)
['lemon', 'test', 'elachi', 'herbal', 'masala']
>>> tea_varity[1:1] = ["test", "test"] 
>>> print(tea_varity)
['lemon', 'test', 'test', 'test', 'elachi', 'herbal', 'masala']
>>> tea_varity[1:3] = []  # insert nothing so as delete only    
>>> print(tea_varity)    
['lemon', 'test', 'elachi', 'herbal', 'masala']
>>> tea_varity.append("oolong")
>>> print(tea_varity)
['lemon', 'elachi', 'herbal', 'masala', 'oolong']
>>> tea_varity.pop()
'oolong'
>>> print(tea_varity)
['lemon', 'elachi', 'herbal', 'masala']
>>> tea_varity.remove('herbal')
>>> print(tea_varity)
['lemon', 'elachi', 'masala']
>>> tea_varity.insert(1 , "oolong")
>>> print(tea_varity)
['lemon', 'oolong', 'elachi', 'masala']
>>> tea_varcopy = tea_varity.copy()
>>> print(tea_varcopy)
['lemon', 'oolong', 'elachi', 'masala']
>>> tea_varcopy.append("black")
>>> print(tea_varcopy)
['lemon', 'oolong', 'elachi', 'masala', 'black']





'''

