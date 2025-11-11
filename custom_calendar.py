def day_from_number(day_number: int):
    if day_number > 7 or day_number < 0:
        return None

    calender = {
        1: "Monday",
        2: "Tuesday",
        3: "Wednesday",
        4: "Thursday",
        5: "Friday",
        6: "Saturday",
        7: "Sunday",
    }
    return calender[day_number]


def day_to_number(day: str):
    calender = {
        "Monday": 1,
        "Tuesday": 2,
        "Wednesday": 3,
        "Thursday": 4,
        "Friday": 5,
        "Saturday": 6,
        "Sunday": 7,
    }
    if day in calender:
        return calender[day]
    else:
        return None
