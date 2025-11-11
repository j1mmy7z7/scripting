import json


class User:
    username = "user"
    email = "something@mail.com"


def create_new_user(data: str) -> User:
    user = User()
    data_dict = json.loads(data)
    if "username" in data_dict and "email" in data_dict:
        user.username = data_dict["username"]
        user.email = data_dict["email"]
        return user
    else:
        return user


def user_to_json(user: User):
    user_dict = user.__dict__
    return json.dumps(user_dict)
