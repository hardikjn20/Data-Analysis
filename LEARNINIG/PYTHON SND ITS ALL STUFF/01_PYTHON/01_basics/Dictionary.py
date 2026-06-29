'''

>>> chai_types = {"Masala" : "spicy", "ginger": "zesty", "lemon":"khati", "green":"mild"}
>>> print(chai_types)
{'Masala': 'spicy', 'ginger': 'zesty', 'lemon': 'khati', 'green': 'mild'}
>>> chai_types["Masala"]
'spicy'
>>> chai_types.get("ginger")
'zesty'
>>> chai_types["Masala"] = "hard spicy"
>>> print(chai_types)       
{'Masala': 'hard spicy', 'ginger': 'zesty', 'lemon': 'khati', 'green': 'mild'}
>>> for chai in chai_types:
...     print(chai)
... 
Masala
ginger
lemon
green
>>> for chai in chai_types:
...     print(chai, chai_types[chai])
... 
Masala hard spicy
ginger zesty
lemon khati
green mild

'''
# ! yaha pe item 
# key + value = item
#  for key , values in chai_types.items():
#     print(key,values)

'''
>>> chai_types["Masala"]
'spicy'
>>> chai_types.get("ginger")
'zesty'
>>> chai_types["Masala"] = "hard spicy"
>>> print(chai_types)
{'Masala': 'hard spicy', 'ginger': 'zesty', 'lemon': 'khati', 'green': 'mild'}
>>> for chai in chai_types:
...     print(chai)
...
Masala
ginger
>>> if "Masala" in chai_types:
...     print("i have masla chai haaaaa")
...
i have masla chai haaaaa
>>> print(len(chai_types))
4
>>> chai_types["earl grey"] = "citrus"
>>> print(chai_types)
{'Masala': 'hard spicy', 'ginger': 'zesty', 'lemon': 'khati', 'green': 'mild', 'earl grey': 'citrus'}
>>> chai_types.pop("earl grey")
'citrus'
>>> print(chai_types)
{'Masala': 'hard spicy', 'ginger': 'zesty', 'lemon': 'khati', 'green': 'mild'}
>>> chai_types.popitem()
('green', 'mild')
>>> print(chai_types)
{'Masala': 'hard spicy', 'ginger': 'zesty', 'lemon': 'khati'}    
>>> tea_shop = {
... "chai" : {"masala" : "spicy" , "ginger":"zesty"} , 
... "cofee" : {"cold" : "sweet" , "black": "expresso"} 
... }
>>> print(tea_shop)
{'chai': {'masala': 'spicy', 'ginger': 'zesty'}, 'cofee': {'cold': 'sweet', 'black': 'expresso'}}
>>> print(tea_shop["chai"])
{'masala': 'spicy', 'ginger': 'zesty'}
>>> print(tea_shop["chai"]["masala"])
spicy
>>> squ_num = {x:x**2 for x in range(10)}
>>> print(squ_num)
{0: 0, 1: 1, 2: 4, 3: 9, 4: 16, 5: 25, 6: 36, 7: 49, 8: 64, 9: 81}
>>> keys = ["masla" , "ginger" , "lemon"]
>>> default_value  = "Delicious"
>>> new_dic = dict.fromkeys(keys, default_value)
>>> new_dic
{'masla': 'Delicious', 'ginger': 'Delicious', 'lemon': 'Delicious'}
# ? this is the problem when two differet list become key and value of a new_dct
>>> new_dic = dict.fromkeys(keys, keys)         
>>> new_dic
{'masla': ['masla', 'ginger', 'lemon'], 'ginger': ['masla', 'ginger', 'lemon'], 'lemon': ['masla', 'ginger', 'lemon']}

'''