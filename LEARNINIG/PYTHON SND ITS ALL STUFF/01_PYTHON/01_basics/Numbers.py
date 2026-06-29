'''
  x=2
  y=3
  z=4
 >>> x+y
 5
 >>> x,y,z
(2, 3, 4)
 >>> x+1,y*2
 (3, 6)
 >>> y%2
 1
 >>> z**3
 64
 >>> 100**2
 10000
 >>> 2*1000
 2000
 >>> 2**100
 1267650600228229401496703205376
 >>> 2**1000
 10715086071862673209484250490600018105614048117055336074437503883703510511249361224931983788156958581275946729175531468251871452856923140435984577574698574803934567774824230985421074605062371141877954182153046474983581941267398767559165543946077062914571196477686542167660429831652624386837205668069376
 >>> result=1/3.0
 >>> result
 0.3333333333333333
 >>> repr('chai')
 "'chai'"
 >>> str('chai')
 'chai' 
 >>> print('ci')
 ci
 >>> 1 < 2
 True
 >>> 5.0 == 5.0
 True
 >>> 4.0 != 5.0
 True

 x = 2
 y = 3
 z = 4

 print(x < y < z )
 not a good practice
  same as x < y and y <z

>>> x = 2
>>> y = 3
>>> z =4
>>> x < y and y < z
True
>>> import math 
>>> math.floor(3.5)
3
>>> math.floor(-3.5)
-4
>>> math.trunc(2.8) 
2
>>> math.trunc(-2.8)
-2
>>> 2 + 1j
(2+1j)
>>> (2+1j)*3
(6+3j)
>>> 0o20
16
>>> 0xff
255
>>> 0b1000
8
>>> oct(64)
'0o100'
>>> hex(64)
'0x40'
>>> bin(64)
'0b1000000'
>>> int('64',16) # a easy for conerting in any number system int('number', base)
100
import random
>>> random.random() 
0.43552440936655024
>>> random.random()
0.37038846838002726
>>> random.randint(1,100)
70
>>> random.randint(1,100)
78
>>> random.randint(1,100)
41
>>> l1 = ['lemon' , 'ginger' , 'elachi', 'mint' , 'masla']    
>>> random.choice(l1)
'masla'
>>> random.choice(l1)
'masla'
>>> random.choice(l1)
'mint'
>>> random.choice(l1)
'ginger'
>>> random.choice(l1)
'masla'
>>> random.choice(l1)
'masla'
>>> random.choice(l1)
'elachi'
>>> random.choice(l1)
'lemon'
>>> random.choice(l1)
'mint'
>>> random.shuffle(l1)
>>> l1
['ginger', 'elachi', 'masla', 'lemon', 'mint']


 0.1 + 0.1 +0.1
0.30000000000000004
>>> 0.1 + 0.1 +0.1 - 0.3
5.551115123125783e-17
>>> (0.1 + 0.1 +0.1) - 0.3
5.551115123125783e-17

to handle these computation we use 

>>> from decimal to Decimal
>>> Decimal('0.1') + Decimal('0.1') + Decimal('0.1')
Decimal('0.3')
>>> Decimal('0.1') + Decimal('0.1') + Decimal('0.1') - Decimal
('0.3')
Decimal('0.0')
>>> from fractions import Fraction
>>> myFra = Fraction(2,7)
>>> myFra
Fraction(2, 7)
>>> setone = {1,2,3,4}
 >>> setone & {1 ,3}  intersections
{1, 3}
>>> setone & {5} 
set()
>>> setone | { 7 , 8} union
{1, 2, 3, 4, 7, 8}
>>> setone - {1 ,2 ,3}
{4}
>>> setone - {4}
{1, 2, 3}
>>> setone - {1 ,2,3,4}
set()
>>> type({})
<class 'dict'>
>>> True == 1
True
>>> False==0
True
>>> True is 1
<stdin-20>:1: SyntaxWarning: "is" with 'int' literal. Did you mean "=="?
False
>>> True + 4 
5

'''
