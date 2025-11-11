import json


def merge_two(first_dict: dict):
    second_dict = {}
    while True:
        print("Add a new entry:")
        print("Key: ")
        key: str = input()
        if key == "exit":
            break
        print("value: ")
        value: int = int(input())
        second_dict[key] = value

    result = first_dict | second_dict
    return json.dumps(result)
