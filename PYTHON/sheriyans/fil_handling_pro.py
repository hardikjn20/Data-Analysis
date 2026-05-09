from pathlib import Path
import os

#! LISTFILE 
def readfileandfolder():
    path = Path('') # empty space means current folder 
    
    # for reading all items in the path i get i using recursiveglog function(read recursively)
    items = list(path.rglob('*'))
    print('*' * 70)
    for index , items in enumerate(items):
        print(f"{index +1} : {items.name} ")
    print('*' * 70)

#! CREATFILE
def createfile():
    try:
        readfileandfolder()
        title = input("enter your file title ") # for new creation 
        p = Path(title)
        if not p.exists():
            with open(p , 'w') as file:
                data = input("writw what you want to write in file ")
                file.write(data)
            print(f"FILE CREATED SUCCESSFULLY ")
        else:
            print("FILE ALREADY EXIST ")

    except Exception as err:
        print(err)

#! READFILE
def rdfile():
    try:
        readfileandfolder()
        name = input("enter name of file for reading ")
        p = Path(name)
        if p.exists() and p.is_file():
            with open(p , 'r') as fs:
                data = fs.read()
                print(data)
            print("Readed Successfully ")
        else:
            print("file doesnot exit ")

    except Exception as err:
        print(err)


#! UPDATEFILE
def updatefile():
    try:
        readfileandfolder()
        name = input("tell which file u want ")
        p = Path(name)
        if p.exists() and p.is_file():
            print("1 changing name of file ")
            print("2 for overwrite data of file ")
            print("3 appending some content of file ")

            res = int(input("tell your response  "))

            if res == 1:
                name2 = input("enter your new name ")
                p2 = Path(name2)
                p.rename(p2)

            elif res == 2:
                with open(p, 'w') as fs:
                    data = input("wht u want u write this will overwrite the data ")
                    fs.write(data)

            elif res == 3:
                with open(p,"a") as fs:
                    data = input("Addd new data in exiting file and data")
                    fs.write(" " +data)                

    except Exception as err:
        print(err)


#! DELETEFILE
def deletefile():
    try:
        readfileandfolder()
        name = input("enter which file u want to delete ")
        p = Path(name)
        if p.exists() and p.is_file():
            os.remove(p)
            print("deleted succesfully")
        else:
            print("No such file exist ")

    except Exception as e:
        print(e)



def main():
    while True: 
        print('-' * 40)
        print("1 for create")
        print("2 for read")
        print("3 for update")
        print("4 for delete")
        print("5 for exit ")
        print('\n')

        check = int(input("enter your response "))
        print('\n')

        if check == 1:
            createfile()
        elif check == 2:
            rdfile()
        elif check == 3:
            updatefile()
        elif check == 4:
            deletefile()
        elif check == 5:
            exit()
        else:
            print("INVALID CHOICE !!!!!!!")



if __name__ == "__main__":
    main()
