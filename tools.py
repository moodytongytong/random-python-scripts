arch = ""
function_prefix = "__builtin_arm_"

prototype_map = {
    "v": "void",
    "v*": "void *",
    ".": "...",
    "i": "int",
    "d": "double",
    "c": "char",
    "f": "float",
    "s": "short",
    "z": "size_t",
    "Ui": "unsigned int",
    "Us": "unsigned short",
    "Uc": "unsigned char",
    "UIs": "unsigned _Constant short", # NEED TO VERIFY THIS
    "CUi": "const unsigned int",
    "WUi": "uint64_t",
    "ZUi": "uint32_t",
    "Zi": "int32_t",
    "Si": "signed int",
    "UNi": "msuint32_t",
    "SNi": "signed msint32_t",
    "Ni": "msint32_t",
    "Cc": "char const",
    "DNi": "msint32_t volatile",
    "CWUi": "const uint64_t",
    "Cv": "void const",
    "LLi": "long long int",
    "LLLUi": "__uint128_t",
    "ULLi": "unsigned long long int",
    "SLLi": "signed long long int",
}

attribute_map = {
    "n": "NoThrow",
    "r": "NoReturn",
    "c": "Const",
    "t": "CustomTypeChecking",
    "r": "NoReturn",
    "j": "ReturnsTwice",
    "h": "RequireDeclaration",
    "i": "RuntimeLibraryFunction",
}

header_map = {
    "INTRIN_H": "intrin.h",
    "ARMACLE_H": "arm_acle.h", # builtinheader.def
}


def translate_prototype(original: str):
    chars = list(original)
    raw_types = []
    long_prototype = ""
    for c in chars:
        if c == "*":
            long_prototype += "*"
            if long_prototype == "C*" or long_prototype == "D*":
                raw_types[-1] += long_prototype
            else:
                raw_types[-1] += "*"
            long_prototype = ""
            continue
        if c.isupper():
            long_prototype += c
            continue
        raw_types.append(long_prototype + c)
        long_prototype = ""
    types = []
    for raw_type in raw_types:
        if "C*" in raw_type:
            types.append(prototype_map[raw_type[:-2]] + " const *")
        elif "D*" in raw_type:
            types.append(prototype_map[raw_type[:-2]] + " volatile *")
        elif "*" in raw_type:
            types.append(prototype_map[raw_type[:-1]] + " *")
        else:
            types.append(prototype_map[raw_type])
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


def translate_header(original: str) -> str:
    return header_map[original]


def translate_signature(original: str) -> str:
    # obtain substring before open parenthesis
    splits = original.split("(")
    function_type = splits[0]
    parameters = splits[1].strip()
    match function_type:
        case "BUILTIN":
            attribute, translation = translate_BUILTIN_parameters(parameters[:-1])
            return attribute, translation
        case "TARGET_BUILTIN":
            attribute, feature, translation = translate_TARGET_BUILTIN_parameters(parameters[:-1])
            return attribute, feature, translation
        case "LANGBUILTIN":
            attribute, lang, translation = translate_LANGBUILTIN_parameters(parameters[:-1])
            return attribute, lang, translation
        case "TARGET_HEADER_BUILTIN":
            attribute, header, lang, feature, translation = translate_TARGET_HEADER_BUILTIN_parameters(parameters[:-1])
            return attribute, header, lang, feature, translation

def translate_TARGET_HEADER_BUILTIN_parameters(original: str):
    splits = original.split(", ")
    function_name = splits[0].replace(function_prefix, "")  # REPLACE ISN'T NEEDED?
    prototype = splits[1].strip()[1:-1]
    attribute = splits[2].strip()[1:-1]
    header = splits[3].strip()
    lang = splits[4].strip()
    feature = splits[5].strip()[1:-1]

    translated_prototype = translate_prototype(prototype)
    header = translate_header(header)
    signature_new = f'def {function_name} : AArch64NoPrefixTargetLibBuiltin<"{translated_prototype}">;'
    return attribute, header, lang, feature, signature_new
    pass

def translate_LANGBUILTIN_parameters(original: str):
    splits = original.split(", ")
    function_name = splits[0].replace(function_prefix, "")  # REPLACE ISN'T NEEDED?
    prototype = splits[1].strip()[1:-1]
    attribute = splits[2][1:-1]
    lang = splits[3].strip()

    translated_prototype = translate_prototype(prototype)
    signature_new = f'def {function_name} : AArch64NoPrefixLangBuiltin<"{translated_prototype}">;'
    return attribute, lang, signature_new

def translate_TARGET_BUILTIN_parameters(original: str):
    splits = original.split(", ")
    function_name = splits[0].replace(function_prefix, "")
    prototype = splits[1].strip()[1:-1]
    attribute = splits[2][1:-1]
    feature = splits[3][1: -1]

    translated_prototype = translate_prototype(prototype)
    signature_new = f'def {function_name} : AArch64TargetBuiltin<"{translated_prototype}">;'
    return attribute, feature, signature_new


def translate_BUILTIN_parameters(original: str) -> str:
    splits = original.split(",")
    function_name = splits[0].replace(function_prefix, "")
    prototype = splits[1][2:-1]
    attribute = splits[2][2:-1]

    translated_prototype = translate_prototype(prototype)
    signature_new = f'def {function_name} : AArch64Builtin<"{translated_prototype}">;'
    return attribute, signature_new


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
    groups = []
    for line in block:
        content = translate_signature(line)
        match len(content):
            case 2: # BUILTIN types
                attribute, signature = content
                has_updated = False
                for group in groups:
                    if group["attributes"] == attribute:
                        group["signatures"].append(signature)
                        has_updated = True
                        break
                if not has_updated:
                    groups.append({
                        "attributes": attribute,
                        "signatures": [signature],
                    })
            case 3: # TargetBuiltin types AND LangBuiltin types
                attribute, item, signature = content
                if item == "ALL_MS_LANGUAGES":
                    lang = item
                    has_updated = False
                    for group in groups:
                        if group["attributes"] == attribute and group.get("lang") == lang:
                            group["signatures"].append(signature)
                            has_updated = True
                            break
                    if not has_updated:
                        groups.append({
                            "attributes": attribute,
                            "lang": lang,
                            "signatures": [signature],
                        })
                else:
                    feature = item
                    has_updated = False
                    for group in groups:
                        if group["attributes"] == attribute and group.get("features") == feature:
                            group["signatures"].append(signature)
                            has_updated = True
                            break
                    if not has_updated:
                        groups.append({
                            "attributes": attribute,
                            "features": feature,
                            "signatures": [signature],
                        })
            case 5: # TARGET_HEADER_BUILTIN
                attribute, header, lang, feature, signature = content
                has_updated = False
                for group in groups:
                    if group["attributes"] == attribute and group["header"] == header and group["lang"] == lang and group["features"] == feature:
                        group["signatures"].append(signature)
                        has_updated = True
                        break
                if not has_updated:
                    groups.append({
                        "attributes": attribute,
                        "header": header,
                        "lang": lang,
                        "features": feature,
                        "signatures": [signature],
                    })
    return groups


def convert_attr_to_str(raw_attributes: str) -> str:
    attributes = translate_attributes(raw_attributes)
    if attributes:
        formatted_string = "["
        for attribute in attributes:
            formatted_string += attribute + ", "
        formatted_string = formatted_string[:-2] + "]"
        return formatted_string
    return ""


def convert_sigs_to_str(signatures: list) -> str:
    formatted_signatures = ""
    for signature in signatures:
        formatted_signatures += f"\t{signature}\n"
    return formatted_signatures


def convert_attr_sig_mapping_to_strings(groups: list):
    formatted_str = ""
    for group in groups:
        attributes = group["attributes"]
        signatures = group["signatures"]
        features = group.get("features", "")
        lang = group.get("lang", "")
        header = group.get("header", "")
        formatted_sigs = convert_sigs_to_str(signatures)
        qualifier_count = 0

        translation = "let "
        if attributes:
            attributes = f"Attributes = {convert_attr_to_str(attributes)}"
            translation += attributes if qualifier_count == 0 else f", {attributes}"
            qualifier_count += 1
        if features:
            features = f'Features = "{features}"'
            translation += features if qualifier_count == 0 else f", {features}"
            qualifier_count += 1
        if lang:
            lang = f'Languages = "{lang}"'
            translation += lang if qualifier_count == 0 else f", {lang}"
            qualifier_count += 1
        if header:
            header = f'Header = "{header}"'
            translation += header if qualifier_count == 0 else f", {header}"
            qualifier_count += 1

        if qualifier_count > 0:
            translation += f" in "
            translation += "{\n" + formatted_sigs + "}\n\n"
            formatted_str += translation
        else:
            formatted_str += formatted_sigs.replace("\t", "") + "\n"
    return formatted_str

def translate_from_and_write_to(source : str, dest : str):
    blocks = process_file(source)
    with open(dest, "a") as destination_file:
        for block in blocks:
            info = translate_block(block)
            translation = convert_attr_sig_mapping_to_strings(info)
            destination_file.write(translation)

if __name__ == "__main__":
    import argparse

    parser = argparse.ArgumentParser(description="Translate builtin definitions from source to destination file")
    parser.add_argument("-arch", type=str, help="Architecture specification (optional)")
    parser.add_argument("source", type=str, help="Source file path")
    parser.add_argument("destination", type=str, help="Destination file path")

    args = parser.parse_args()

    arch = args.arch

    translate_from_and_write_to(args.source, args.destination)

