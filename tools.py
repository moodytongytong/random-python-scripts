prototype_map = {
    "v": "void",
    ".": "...",
    "i": "int",
}

#TODO decide whether to put the upper case and lower case types in two separate dictionaries

def translate_prototype(original: str):
    chars = list(original)
    types = []
    for c in chars:
        types.append(prototype_map[c])
    prototype_output = types[0]
    types.pop(0)
    prototype_input = ""
    for type in types:
        prototype_input += type + ", "
    prototype = f"{prototype_output} ({prototype_input[:-2]})"
    return prototype