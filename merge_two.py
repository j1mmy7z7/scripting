import json


def merge_two(first_dict: dict):
    second_dict = {}
    while True:
        print("Add a new entry:")
        key = input("Key: ")
        if key == "exit":
            break
        value: int = int(input("value: "))
        second_dict[key] = value

    result = first_dict | second_dict
    return json.dumps(result)
