import json


def get_recipes(file_name: str):
    with open(file_name, "r") as file:
        data: dict = json.load(file)

    return data


if __name__ == "__main__":
    print(get_recipes("recipes_data.json"))
