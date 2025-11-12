import sys
import os


def processfile(file_name: str):
    output = open("out.txt", "w")
    with open(file_name, "r") as file:
        lines = file.readlines()

    for line in lines:
        if "pineapple" not in line:
            output.write(line)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(1)
    file_path = sys.argv[1]
    if os.path.isfile(file_path) and os.access(file_path, os.R_OK):
        processfile(file_path)
    else:
        sys.exit(1)
