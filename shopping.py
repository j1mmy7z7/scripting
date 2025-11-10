def remember_the_apple(shopping_list: list):
    if len(shopping_list) == 0:
        return shopping_list
    is_found: bool = False
    for item in shopping_list:
        if item == "apple":
            is_found = True

    if is_found:
        return shopping_list
    else:
        shopping_list.append("apple")
        return shopping_list
