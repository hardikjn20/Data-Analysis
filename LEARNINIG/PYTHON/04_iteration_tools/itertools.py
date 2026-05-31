import time
print("chai is here")
users = " hardik"
print(users)

'''
>>> f = open("itertools.py")
>>> f.readline()
'import time\n'
>>> f.readline()
'print("chai is here")\n'
>>> f.readline()
'users = " hardik"\n'
>>> f.readline()
'print(users)'
>>> f.readline()
''
>>> f.readline()
''
>>> f.readline()
''
>>> f = open("itertools.py")
>>> f.__next__()
'import time\n'
>>> f.__next__()
'print("chai is here")\n'
>>> f.__next__()
'users = " hardik"\n'
>>> f.__next__()
'print(users)'
>>> f.__next__()
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
    f.__next__()
    ~~~~~~~~~~^^
StopIteration
>>> for line in open('itertools.py'):
...     print(line)
... 
import time

print("chai is here")

users = " hardik"

print(users)

>>> f = open("itertools.py")
>>> while True:
...     line = f.readline()
...     if not line : break
...     print(line, end='')
... 
import time
print("chai is here")
users = " hardik"
print(users)

>>> myList = [1 ,2 ,3 ,4]
>>> I = iter(myList)
>>> I
<list_iterator object at 0x000002005144F4C0>
>>> I.__next__()
1
>>> I.__next__()
2
>>> I.__next__()
3
>>> I.__next__()
4()
>>> I.__next__()
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
    I.__next__()
    ~~~~~~~~~~^^
StopIteration
>>> I
<list_iterator object at 0x000002005144F4C0>

>>> h = open('itertools.py')
>>> iter(h) 
<_io.TextIOWrapper name='itertools.py' mode='r' encoding='cp1252'>
>>> iter(h) is h 
True #! this is true for file onlynot for list
# ! so from this it proove ki file ko jab aap ek variable mai refernce lete ho vo apne aap mai iteratable object hai 
# ? lekin list mai nahi hota itertable obejct only ACTUAL OBJECT KA REFERNCE HOT HAI
>>> iter(h) is h.__iter__()
True
'''


