function_prefix = "__builtin_arm_"

prototype_map = {
    "v": "void",
    ".": "...",
    "i": "int",
    "Ui": "uint",
    "WUi": "uint64_t",
    "ZUi": "uint32_t",
}

attribute_map = {
    "n": "NoThrow",
    "c": "Const",
    "t": "CustomTypeChecking",
}


def translate_prototype(original: str):
    chars = list(original)
    types = []
    long_prototype = ""
    for c in chars:
        if c.isupper():
            long_prototype += c
            continue
        types.append(prototype_map[long_prototype + c])
        long_prototype = ""
    prototype_output = types[0]
    types.pop(0)
    prototype_input = ""
    for type in types:
        prototype_input += type + ", "
    prototype = f"{prototype_output} ({prototype_input[:-2]})"
    return prototype


def translate_attributes(original: str) -> list:
    attributes = []
    chars = list(original)
    for c in chars:
        attributes.append(attribute_map[c])
    return attributes


def translate_signature(original: str) -> str:
    # obtain substring before open parenthesis
    splits = original.split("(")
    function_type = splits[0]
    parameters = splits[1].strip()
    match function_type:
        case "BUILTIN":
            attribute, translation = translate_BUILTIN_parameteres(parameters[:-1])
            return attribute, translation


def translate_BUILTIN_parameteres(original: str) -> str:
    splits = original.split(",")
    function_name = splits[0].replace(function_prefix, "")
    prototype = splits[1][2:-1]
    attribute = splits[2][2:-1]

    translated_prototype = translate_prototype(prototype)
    signature_new = f'def {function_name} : AArch64Builtin<"{translated_prototype}">;'
    return attribute, signature_new


def split_parameters(original: str) -> list:
    parameters = []
    raw_params = original.split(",")
    return parameters
    # MIGHT NOT NEED THIS FUNCTION until repetition apperas


# TODO, use the attributes to group functions


def process_file(filepath: str) -> list:
    file = open(filepath)
    lines = file.readlines()
    blocks = []
    block = []
    while lines:
        line = lines.pop(0)
        if line[0] in "#/":
            continue
        elif line[0] == "\n":
            if block:
                blocks.append(block)
            block = []
        else:
            block.append(line)
    if block:
        blocks.append(block)
    return blocks


def translate_block(block: list) -> dict:
    attribute_to_signatures = {}
    for line in block:
        attribute, signature = translate_signature(line)
        existing_signatures = attribute_to_signatures.get(attribute, set())
        existing_signatures.add(signature)
        attribute_to_signatures[attribute] = existing_signatures
    return attribute_to_signatures


def convert_signatures_to_strings(block: dict):
    # formatted_string = ""
    # for raw_attributes, signatures in block:
    #    attributes = translate_attributes(raw_attributes)
    #    attributes_str = ""
    #    for attribute in attributes:
    #        attributes_str += attribute + ", "
    #    formatted_string = f"let Attributes = [{attributes_str[:-2]}] in "

    #    signatures_str = "{\n"
    #    for signature in signatures:
    #        signatures_str += f"\t{signature}\n"
    #    signatures_str += "}"
    #    print(f"formatted signature str is {signatures_str}")
    #    formatted_string += signatures_str

    # print(f"The return string is {formatted_string}")
    # return formatted_string
    return 'let Attributes = [NoThrow, Const] in {\n\tdef rbit : AArch64Builtin<"uint (uint)">;\n\tdef rbit64 : AArch64Builtin<"uint64_t (uint64_t)">;\n\tdef cls : AArch64Builtin<"uint (uint32_t)">;\n\tdef cls64 : AArch64Builtin<"uint (uint64_t)">;\n\tdef clz : AArch64Builtin<"uint (uint32_t)">;\n\tdef clz64 : AArch64Builtin<"uint (uint64_t)">;\n}'


# TODO might need a separate function to format attributes, and then a separate function to format signatures


def convert_attr_to_str(raw_attributes: str) -> str:
    attributes = translate_attributes(raw_attributes)
    if attributes:
        formatted_string = "["
        for attribute in attributes:
            formatted_string += attribute + ", "
        formatted_string = formatted_string[:-2] + "]"
        return formatted_string
    return ""


def convert_sigs_to_str(signatures: set) -> str:
    return '\tdef rbit : AArch64Builtin<"uint (uint)">;\n\tdef rbit64 : AArch64Builtin<"uint64_t (uint64_t)">;\n\tdef cls : AArch64Builtin<"uint (uint32_t)">;\n\tdef cls64 : AArch64Builtin<"uint (uint64_t)">;\n\tdef clz : AArch64Builtin<"uint (uint32_t)">;\n\tdef clz64 : AArch64Builtin<"uint (uint64_t)">;\n'
