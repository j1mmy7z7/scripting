import re


def tokenize(sentence: str) -> list[str]:
    pattern: str = "[#$%&'()*+,-./:;<=>?@[\\]^_`{|}~!]"
    re_string: str = re.sub(pattern, " ", sentence)
    return re_string.lower().split()
