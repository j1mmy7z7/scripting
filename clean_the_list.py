def clean_list(items: list):
    if len(items) == 0:
        return items

    items = list(map(lambda x: x.strip().capitalize(), items))

    if "Milk" not in items:
        items.append("Milk")

    items = [f"{i+1}/ {item}" for i, item in enumerate(items)]
    return items
