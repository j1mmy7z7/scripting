import sys


def capture_input(rep: int):
    candidates: dict = {}
    for _ in range(rep):
        print("Add a new candidate:")
        name: str = input("name: ")
        age: int = int(input("age: "))
        candidates[name] = age

    for k, v in candidates.items():
        if v < 18:
            print(f"{k} is not eligible (underaged)")
        elif v > 60:
            print(f"{k} is not eligible (over the legal age)")
        else:
            print(f"{k} is eligible")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Error: wrong number of arguments")
        sys.exit(1)
    else:
        capture_input(int(sys.argv[1]))
