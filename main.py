from tkinter import *
import json

root = Tk()
root.title('PYPEO - Python Plataform for Evolutionary Optimization')
root.geometry("900x750")


class Main:
    algorithms = {}

    def __init__(self, master):
        my_frame = Frame(master)
        my_frame.pack()

        file = open('algorithms/list.json')
        algorithmsList = json.load(file)
        file.close()
        algorithmsListBox = []

        for i in algorithmsList:
            print(i)
            print(algorithmsList[i])
            print(algorithmsList[i]['main_location'])

        self.myButton = Button(master, text="Run test!", command=self.clicker)
        self.myButton.pack(pady=20)

    def clicker(self):
        print("Look at you... you clicked a button!")


main = Main(root)

root.mainloop()
