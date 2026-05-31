
#? ENCAPSULATION AND POLYMORPHISIM
class Car:

    total_car = 0 # class variable

    def __init__(self,brand,model):
        self.__brand = brand # __ use kiya for private 
        self.__model = model    
        Car.total_car +=  1   # self.total_car csn also use 

    def get_brand(self): # getter method we can use any other name also chai_brand but not good
        return self.__brand + " !"
    
    def full_name(self):
        return f"{self.__brand}  {self.__model}"
    
    def fuel_type(self):
        return "Petrol or Diesel"
    
    @staticmethod
    def general_desc():
        return "Cars are means of transprot"
    
    @property
    def model(self):
        return self.__brand


#? INHERTIANCE 
# class ElectricCar(Car):
#     def __init__(self,brand,model,battery_size):
#         super().__init__(brand,model)
#         self.battery_size = battery_size

#     def fuel_type(self):
#         return "Electric Charge"


# my_tesla = ElectricCar("Tesla" , "Model S" , "100kwh")
# print(my_tesla.fuel_type())

# my_tvtv = Car("TATA" , "SAFARI")
# my_tvtv1 = Car("TATA" , "Harrier")
# Car("Maruti Suzuki" , "waganor")
# print(my_tvtv.fuel_type())
# print(Car.total_car)

# print(my_tvtv.general_desc())  #! or yeh use hi nahi kar skata bcz static hsi method
# print(Car.general_desc()) #! self dene ke need nahi hai 

myTata = Car("tata","curv")
# print(myTata.full_name()) #! tata curv
# myTata.model="neon" #! overwrite kar paa rha model ko 
# print(myTata.full_name())
# print(myTata.model)
print(myTata.model) 
#! this is not accesible to hume @property decorator use karna padega uper or hume isme as model use karna padega not funtion



# my_Ecar = ElectricCar("Toyota", "Supra", "500KWH")
# print(my_Ecar.brand , my_Ecar.model, my_Ecar.battery_size)
# print(my_Ecar.full_name())

#! print(my_Ecar.__brand)  yeh work nhi kare direct use not allowed

# print(my_Ecar.get_brand())























