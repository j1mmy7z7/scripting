import json
import os

def iterate_dict(data: dict, result: dict) -> dict[str, str]:
    for key, value in data.items():
        if isinstance(value, dict):
            iterate_dict(value, result)
        else:
            if key in ("password", "secret"):
                result[key] = value
    return result

def credentials_search():
    if not os.path.isfile("logs.json"):
        return

    if not os.access("logs.json", os.R_OK):
        return

    if os.path.getsize("logs.json") == 0:
        return

    try:
        with open("logs.json", 'r') as file:
            data= json.load(file)
    except:
        return
    credential: dict = {}
    result: dict = iterate_dict(data, credential)    

    if result:
        with open("credentials.json", "w") as res:
            res.write(json.dumps(result))

if __name__ == "__main__":
    credentials_search()
