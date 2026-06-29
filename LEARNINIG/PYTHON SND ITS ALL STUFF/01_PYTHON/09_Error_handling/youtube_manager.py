import json 

def load_data():
    try:
        with open("youtube.txt" , "r") as file:
            return json.load(file) # json data ko load kar rahe hai file se or json mai convert kar rahe hai
            # list type aa rha but yeh json list hai            
    except FileNotFoundError: 
        print("No data found. Starting with an empty list.")
        return []


def save_data_helper_to_file(videos): 
    with open('youtube.txt' , 'w') as file:
        json.dump(videos , file) # videos ko json format mai convert kar ke file mai save kar rahe hai        


def list_all_videos(videos):
    
    if not videos:
        print("no videos found.")
    else:
       print("\n")
       print("*" * 70)
       for index,video in enumerate(videos , start=1) :
           print(f"{index}. Name: {video['title']} , Duration: {video['time']} ")
       print("\n")
       print("*" * 70)
    

def add_video(videos):
    input_title = input("Enter the title of the video: ")
    input_time = input("Enter the time of the video: ")
    videos.append({"title": input_title , "time": input_time}) 
    save_data_helper_to_file(videos)


def update_video(videos):
    
    list_all_videos(videos)
    index = int(input("Enter the video number to update "))
    
    if 1 <= index <= len(videos):
        name = input("enter new video name ")
        time = input("enter new video time ")
        videos[index-1] = {'name':name, 'time':time} # new updated value at the perfect index as user say we take 1 from user but actual from 0
        save_data_helper_to_file(videos)
    else:
        print("Invalid index selected")


def delete_video(videos):
    
    list_all_videos(videos)
    index =  int(input("enter video no to be deleted "))
    
    if 1 <= index <= len(videos):
        del videos[index-1]
        save_data_helper_to_file(videos)
    else:
        print("invalid index ")


def exit_program():
    print("Exiting the program. Goodbye!")
    exit()


#! yeh program start yha se hoga
def main(): # main ek special function 

    videos = load_data()
    while True:
        print("\n Youtube Manager | choose an option ")

        # choices de rahe hai (functionality)
        print("1. List all youtube videos ")
        print("2. Add a youtube video ")
        print("3. Update a youtube video ")
        print("4. Delete a youtube video ")
        print("5. Exit ")

        choice = input("Enter your Choice => ") # user input le rahe 


        match choice:  # like switch case
            case '1':
                list_all_videos(videos)
            case '2':
                add_video(videos) # yha humne videos as list mana hai 
            case '3':
                update_video(videos)
            case '4':
                delete_video(videos)
            case '5':
                exit_program()
            case _: # default case
                print("Invalid choice. Please try again.")


if __name__ == "__main__":  #! way of calling
    main() 