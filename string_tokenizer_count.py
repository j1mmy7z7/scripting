import re


def tokenize(sentence: str) -> list[str]:
    pattern = "[!\"#$%&'()*+,-./:;<=>?@[\\]^_`{|}~]|[^a-zA-Z0-9]"
    re_string: str = re.sub(pattern, " ", sentence)
    return re_string.lower().split()

def tokenizer_counter(sentence: str) -> dict:
    token_string: list[str] = tokenize(sentence)
    result: dict[str, int] = {}
    for word in token_string:
        if word in result:
            result[word] +=1
        else:
            result[word] = 1

    result: dict[str, int] = dict(sorted(result.items()))
    return result

if __name__ == "__main__":
    string: str = "This is a test sentence, with various words and 123 numbers!"
    result = tokenizer_counter(string)
    print(result)
