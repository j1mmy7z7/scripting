import json
import datetime as dt


def to_do(input: list[tuple[dt.date, str]]):
    with open("output.txt", "w") as file:
        for data in input:
            text = f"{data[0].strftime('%A %d %B %Y')}: {data[1]}\n"
            file.write(text)


# if __name__ == "__main__":
#     to_do_list = [
#         (dt.date(2022, 6, 1), "fix the seat"),
#         (dt.date(2022, 6, 2), "take the trash"),
#     ]
#     to_do(to_do_list)
