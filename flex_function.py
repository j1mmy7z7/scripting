
def create_person(firstname: str, lastname: str, age: int | None = None, gender: str | None = None,*, size: float=1.83, job:str="taxidermist"):
    result: dict = {}
    result["first_name"] = firstname
    result["last_name"] = lastname
    result["age"] = age
    result["gender"] = gender
    result["size"] = size
    result["job"] = job
    return result
