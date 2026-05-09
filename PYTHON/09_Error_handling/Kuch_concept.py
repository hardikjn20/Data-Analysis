
#! (1) jitni bhi values ek bar enumerate ban jati hai ek bar fie vo list(KEY_VALUE PAIRS ) ki mai convert ho sakti hai

'''
>>> x = ("Masala" , "lemon" , "ginger")
>>> enumerate(x)
<enumerate object at 0x000001F997389D50>
>>> y = enumerate(x)
>>> y
<enumerate object at 0x000001F997886F70>
>>> list(y)
[(0, 'Masala'), (1, 'lemon'), (2, 'ginger')]


>>> file = open('test.py',  'w') #! yeh w file ko bana dega agar present nahi hogi toh
'''

file = open('youtube.txt' , 'w')

# basic way to handle files (yha hume khud handle karna padta )
try:
    file.write('chai or code')
finally:
    file.close()

# easy way(it will handle by itslef )
with open('youtube.txt', 'w') as file:
    file.write("chai aur python")



