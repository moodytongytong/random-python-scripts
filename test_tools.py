from tools import (
    translate_prototype,
    translate_attributes,
    translate_signature,
    process_file,
    translate_block,
    convert_attr_sig_mapping_to_strings,
    convert_attr_to_str,
    convert_sigs_to_str,
)


def test_translate_prototype_lower_case():
    assert translate_prototype("v.") == "void (...)"
    assert translate_prototype("i.") == "int (...)"
    assert translate_prototype("v") == "void ()"


def test_translate_prototype_with_upper_case():
    assert translate_prototype("UiUi") == "uint (uint)"
    assert translate_prototype("WUiWUi") == "uint64_t (uint64_t)"
    assert translate_prototype("UiZUi") == "uint (uint32_t)"


def test_translate_attribute_maps_correctly():
    expected_output_for_t = ["CustomTypeChecking"]
    assert translate_attributes("t") == expected_output_for_t

    expected_output_for_nc = ["NoThrow", "Const"]
    assert translate_attributes("nc") == expected_output_for_nc


def test_translate_BUILDIN_signature_correctly():
    expected_output_ldrex = 'def ldrex : AArch64Builtin<"void (...)">;'
    original_ldrex = 'BUILTIN(__builtin_arm_ldrex, "v.", "t")'
    ldrex_attribute, ldrex_signature = translate_signature(original_ldrex)
    assert ldrex_attribute == "t"
    assert ldrex_signature == expected_output_ldrex

    expected_output_stlex = 'def stlex : AArch64Builtin<"int (...)">;'
    original_stlex = 'BUILTIN(__builtin_arm_stlex, "i.", "t")'
    stlex_attribute, stlex_signature = translate_signature(original_stlex)
    assert stlex_attribute == "t"
    assert stlex_signature == expected_output_stlex

    expected_output_rbit64 = 'def rbit64 : AArch64Builtin<"uint64_t (uint64_t)">;'
    original_rbit64 = 'BUILTIN(__builtin_arm_rbit64, "WUiWUi", "nc")'
    rbit64_attribute, rbit64_signature = translate_signature(original_rbit64)
    assert rbit64_attribute == "nc"
    assert rbit64_signature == expected_output_rbit64

    expected_output_cls = 'def cls : AArch64Builtin<"uint (uint32_t)">;'
    original_cls = 'BUILTIN(__builtin_arm_cls, "UiZUi", "nc")'
    cls_attribute, cls_signature = translate_signature(original_cls)
    assert cls_attribute == "nc"
    assert cls_signature == expected_output_cls


def test_file_processor_returns_the_correct_blocks_of_code():
    filepath = "test_data/BuiltinsAArch64.def"
    blocks = process_file(filepath)
    assert len(blocks) == 42

    filepath = "test_data/BuiltinsTestBlocks.def"
    blocks = process_file(filepath)
    assert len(blocks) == 2


def test_a_block_is_translated_and_grouped_by_attributes():
    filepath = "test_data/BuiltinsTestBlocks.def"
    blocks = process_file(filepath)

    expected_output_1 = {
        "nc": [
            'def rbit : AArch64Builtin<"uint (uint)">;',
            'def rbit64 : AArch64Builtin<"uint64_t (uint64_t)">;',
            'def cls : AArch64Builtin<"uint (uint32_t)">;',
            'def cls64 : AArch64Builtin<"uint (uint64_t)">;',
            'def clz : AArch64Builtin<"uint (uint32_t)">;',
            'def clz64 : AArch64Builtin<"uint (uint64_t)">;',
        ]
    }
    assert translate_block(blocks[1]) == expected_output_1

    expected_output_0 = {
        "t": [
            'def ldrex : AArch64Builtin<"void (...)">;',
            'def ldaex : AArch64Builtin<"void (...)">;',
            'def strex : AArch64Builtin<"int (...)">;',
            'def stlex : AArch64Builtin<"int (...)">;',
        ],
        "": ['def clrex : AArch64Builtin<"void ()">;'],
    }
    assert translate_block(blocks[0]) == expected_output_0


def test_attributes_correctly_formatted_into_a_string():
    expected = "[NoThrow, Const]"
    assert convert_attr_to_str("nc") == expected

    assert convert_attr_to_str("") == ""


def test_signatures_correctly_formatted_into_a_string():
    input = [
        'def rbit : AArch64Builtin<"uint (uint)">;',
        'def rbit64 : AArch64Builtin<"uint64_t (uint64_t)">;',
        'def cls : AArch64Builtin<"uint (uint32_t)">;',
        'def cls64 : AArch64Builtin<"uint (uint64_t)">;',
        'def clz : AArch64Builtin<"uint (uint32_t)">;',
        'def clz64 : AArch64Builtin<"uint (uint64_t)">;',
    ]

    expected_rbit = '\tdef rbit : AArch64Builtin<"uint (uint)">;\n'
    expected_rbit64 = '\tdef rbit64 : AArch64Builtin<"uint64_t (uint64_t)">;\n'
    expected_cls = '\tdef cls : AArch64Builtin<"uint (uint32_t)">;\n'
    expected_cls64 = '\tdef cls64 : AArch64Builtin<"uint (uint64_t)">;\n'
    expected_clz = '\tdef clz : AArch64Builtin<"uint (uint32_t)">;\n'
    expected_clz64 = '\tdef clz64 : AArch64Builtin<"uint (uint64_t)">;\n'

    result = convert_sigs_to_str(input)
    assert expected_clz in result
    assert expected_clz64 in result
    assert expected_cls in result
    assert expected_cls64 in result
    assert expected_rbit in result
    assert expected_rbit64 in result


def test_groups_of_attributes_and_signatures_correctly_formatted_into_strings():
    filepath = "test_data/BuiltinsTestBlocks.def"
    blocks = process_file(filepath)
    input_0 = translate_block(blocks[0])
    input_1 = translate_block(blocks[1])

    expected_output_0 = 'let Attributes = [CustomTypeChecking] in {\n\tdef ldrex : AArch64Builtin<"void (...)">;\n\tdef ldaex : AArch64Builtin<"void (...)">;\n\tdef strex : AArch64Builtin<"int (...)">;\n\tdef stlex : AArch64Builtin<"int (...)">;\n}\ndef clrex : AArch64Builtin<"void ()">;\n'
    assert convert_attr_sig_mapping_to_strings(input_0) == expected_output_0

    expected_output_1 = 'let Attributes = [NoThrow, Const] in {\n\tdef rbit : AArch64Builtin<"uint (uint)">;\n\tdef rbit64 : AArch64Builtin<"uint64_t (uint64_t)">;\n\tdef cls : AArch64Builtin<"uint (uint32_t)">;\n\tdef cls64 : AArch64Builtin<"uint (uint64_t)">;\n\tdef clz : AArch64Builtin<"uint (uint32_t)">;\n\tdef clz64 : AArch64Builtin<"uint (uint64_t)">;\n}\n'
    assert convert_attr_sig_mapping_to_strings(input_1) == expected_output_1


#TODO need to work with pointers from prototype, need to add a test for this
#TODO go through examples and add more prototypes to the map
#TODO need to work with TARGET_BUILTIN, LANGBUILTIN, TARGET_HEADER_BUILTIN (the name uses a different prefix)

