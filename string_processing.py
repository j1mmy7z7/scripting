import re


def tokenize(sentence: str) -> list[str]:
    pattern = "[!\"#$%&'()*+,-./:;<=>?@[\\]^_`{|}~]|[^a-zA-Z0-9]"
    re_string: str = re.sub(pattern, " ", sentence)
    return re_string.lower().split()
