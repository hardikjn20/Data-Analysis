'''
>>> chai = "lemon chai"
>>> chai   # this only works for terminal
'lemon chai'
>>> print(chai)
lemon chai
>>> slice_chai = chai[0:5]
>>> print(slice_chai)
lemon
>>> chai[0:6]
'lemon '
>>> chai[-1]
'i'
>>> num_list = "0123456789"
>>> num_list[:]
'0123456789'
>>> num_list[-1:]
'9'
>>> num_list[-1::]
'9'
>>> num_list[:-1]
'012345678'
>>> num_list[::-1]
'9876543210'
chai = "   Masla chai   "
>>> chai
'   Masla chai   '
>>> print(chai.strip())
Masla chai
>>> chai = "Lemon Chai"
>>> chai
'Lemon Chai'
>>> print(chai.replace("lemon" , "ginger"))
Lemon Chai
>>> print(chai.replace("Lemon" , "ginger"))
ginger Chai
>>> chai = "Lemon, Ginge, Masla, Mint"    
>>> print(chai.split())
['Lemon,', 'Ginge,', 'Masla,', 'Mint']
>>> print(chai.split(", "))
['Lemon', 'Ginge', 'Masla', 'Mint']
>>> chai = "Masala Chai"
>>> print(chai.find("Masala"))
0
>>> print(chai.find("masala")) # if not find then it retun -1 it is not negative index
-1 
#  list to string 
>>> chai_var = ["lemon", "masala", "ginger"]
>>> chai_var
['lemon', 'masala', 'ginger']
>>> print("".join(chai_var))
lemonmasalaginger
>>> print(" ".join(chai_var))
lemon masala ginger
>>> print("- ".join(chai_var))
lemon- masala- ginger
>>> print(", ".join(chai_var))
lemon, masala, ginger


>>> chai = "lemon tea"
>>> for letter in chai:
...     print(letter, end = " ")
...      
l e m o n   t e a 

>>> chai = "he said, \"Masala chai is awesome\" "
>>> chai
'he said , "masala chai is awesome" '
>>> chai = "masala\nchai"
>>> chai
'masala\nchai'
>>> print(chai)
masala
chai
>>> chai = r"masala\nchai"  # put r and after double quotes mai string give exact same output
>>> print(chai)
masala\nchai

'''