import shutil

def check_disk():
    total, used, free = shutil.disk_usage("/")
    percent = used / total * 100
    print("Disk used:", round(percent), "%")
    if percent >= 80:
        print("WARNING: disk is almost full!")
    else:
        print("OK: disk is fine")

def add_note():
    note = input("Type your note: ")
    with open("notes.txt", "a") as f:
        f.write(note + "\n")
    print("Saved.")

def show_notes():
    try:
        with open("notes.txt") as f:
            print(f.read())
    except FileNotFoundError:
        print("No notes yet.")

name = input("What is your name? ")
print("Hello,", name)
print("Welcome to Linux and Python!")

while True:
    print()
    print("1) Check disk")
    print("2) Add a note")
    print("3) Show my notes")
    print("4) Quit")
    choice = input("Pick a number: ")

    if choice == "1":
        check_disk()
    elif choice == "2":
        add_note()
    elif choice == "3":
        show_notes()
    elif choice == "4":
        print("Bye,", name)
        break
    else:
        print("Please pick 1, 2, 3 or 4.")
