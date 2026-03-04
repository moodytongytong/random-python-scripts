from tools import (
    translate_prototype,
    translate_attributes,
    translate_signature,
    translate_header,
    process_file,
    translate_block,
    convert_attr_sig_mapping_to_strings,
    convert_attr_to_str,
    convert_sigs_to_str,
    translate_from_and_write_to,
)


def test_translate_prototype_lower_case():
    assert translate_prototype("v.") == "void (...)"
    assert translate_prototype("i.") == "int (...)"
    assert translate_prototype("v") == "void ()"


def test_translate_prototype_with_upper_case():
    assert translate_prototype("UiUi") == "unsigned int (unsigned int)"
    assert translate_prototype("WUiWUi") == "uint64_t (uint64_t)"
    assert translate_prototype("UiZUi") == "unsigned int (uint32_t)"

def test_translate_prototype_with_pointers():
    assert translate_prototype("v*v*") == "void * (void *)"
    assert translate_prototype("Uiv*Ui") == "unsigned int (void *, unsigned int)"

def test_translate_prototype_with_reversed_notations():
    assert translate_prototype("UicC*") == "unsigned int (char const *)"
    assert translate_prototype("ssD*") == "short (short volatile *)"
    assert translate_prototype("LLiLLiD*") == "long long int (long long int volatile *)"
    assert translate_prototype("NiNiD*") == "msint32_t (msint32_t volatile *)"

def test_translate_strange_prototypes_correctly():
    assert translate_prototype("UcUNi*UNi") == "unsigned char (msuint32_t *, msuint32_t)"
    assert translate_prototype("vv*CWUi*") == "void (void *, const uint64_t *)"
    assert translate_prototype("vCv*WUi*") == "void (void const *, uint64_t *)"
    assert translate_prototype("v*v*D*v*") == "void * (void * volatile *, void *)"

def test_translate_attribute_maps_correctly():
    expected_output_for_t = ["CustomTypeChecking"]
    assert translate_attributes("t") == expected_output_for_t

    expected_output_for_nc = ["NoThrow", "Const"]
    assert translate_attributes("nc") == expected_output_for_nc

def test_translate_header_correctly():
    expected_output_0 = "intrin.h"
    original_0 = "INTRIN_H"
    assert translate_header(original_0) == expected_output_0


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

    expected_output_cls = 'def cls : AArch64Builtin<"unsigned int (uint32_t)">;'
    original_cls = 'BUILTIN(__builtin_arm_cls, "UiZUi", "nc")'
    cls_attribute, cls_signature = translate_signature(original_cls)
    assert cls_attribute == "nc"
    assert cls_signature == expected_output_cls

def test_translate_TARGET_BUILTIN_signature_correctly():
    expected_output_irg = 'def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;'
    original_irg = 'TARGET_BUILTIN(__builtin_arm_irg, "v*v*Ui", "t", "mte")'
    irg_attribute, irg_feature, irg_signature = translate_signature(original_irg)
    assert irg_feature == "mte"
    assert irg_attribute == "t"
    assert irg_signature == expected_output_irg

    expected_output_gmi = 'def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;'
    original_gmi = 'TARGET_BUILTIN(__builtin_arm_gmi, "Uiv*Ui", "t", "mte")'
    gmi_attribute, gmi_feature, gmi_signature = translate_signature(original_gmi)
    assert gmi_feature == "mte"
    assert gmi_attribute == "t"
    assert gmi_signature == expected_output_gmi

    expected_output_addg = 'def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;'
    original_addg = 'TARGET_BUILTIN(__builtin_arm_addg, "v*v*Ui", "t", "mte")'
    addg_attribute, addg_feature, addg_signature = translate_signature(original_addg)
    assert addg_feature == "mte"
    assert addg_attribute == "t"
    assert addg_signature == expected_output_addg

    expected_output_ldg = 'def ldg : AArch64TargetBuiltin<"void * (void *)">;'
    original_ldg = 'TARGET_BUILTIN(__builtin_arm_ldg, "v*v*", "t", "mte")'
    ldg_attribute, ldg_feature, ldg_signature = translate_signature(original_ldg)
    assert ldg_feature == "mte"
    assert ldg_attribute == "t"
    assert ldg_signature == expected_output_ldg

# TODO need more tests for NoPrefix types

def test_translate_LANG_BUILTIN_signature_correctly():
    expected_output_dmb = 'def __dmb : AArch64NoPrefixLangBuiltin<"void (unsigned int)">;'
    original_dmb = 'LANGBUILTIN(__dmb, "vUi", "nc", ALL_MS_LANGUAGES)'
    dmb_attribute, dmb_lang, dmb_signature = translate_signature(original_dmb)
    assert dmb_lang == "ALL_MS_LANGUAGES"
    assert dmb_attribute == "nc"
    assert dmb_signature == expected_output_dmb

    expected_output_yield = 'def __yield : AArch64NoPrefixLangBuiltin<"void ()">;'
    original_yield = 'LANGBUILTIN(__yield, "v", "",   ALL_MS_LANGUAGES)'
    yield_attribute, yield_lang, yield_signature = translate_signature(original_yield)
    assert yield_lang == "ALL_MS_LANGUAGES"
    assert yield_attribute == ""
    assert yield_signature == expected_output_yield


def test_translate_TARGET_HEADER_BUILTIN_signature_correctly():
    expected_output_bitScanForward = 'def _BitScanForward : AArch64NoPrefixTargetLibBuiltin<"unsigned char (msuint32_t *, msuint32_t)">;'
    original_bitScanForward = 'TARGET_HEADER_BUILTIN(_BitScanForward, "UcUNi*UNi", "nh", INTRIN_H, ALL_MS_LANGUAGES, "")'
    bitScanForward_attribute, bitScanForward_header, bitScanForward_lang, bitScanForward_feature, bitScanForward_signature = translate_signature(original_bitScanForward)
    assert bitScanForward_feature == ""
    assert bitScanForward_attribute == "nh"
    assert bitScanForward_header == "intrin.h"
    assert bitScanForward_lang == "ALL_MS_LANGUAGES"
    assert bitScanForward_signature == expected_output_bitScanForward

    expected_output_1 = 'def _InterlockedExchangeAdd_acq : AArch64NoPrefixTargetLibBuiltin<"msint32_t (msint32_t volatile *, msint32_t)">;'
    original_1 = 'TARGET_HEADER_BUILTIN(_InterlockedExchangeAdd_acq, "NiDNi*Ni", "nh", INTRIN_H, ALL_MS_LANGUAGES, "")'
    bitScanForward_attribute, bitScanForward_header, bitScanForward_lang, bitScanForward_feature, bitScanForward_signature = translate_signature(original_1)
    assert bitScanForward_feature == ""
    assert bitScanForward_attribute == "nh"
    assert bitScanForward_header == "intrin.h"
    assert bitScanForward_lang == "ALL_MS_LANGUAGES"
    assert bitScanForward_signature == expected_output_1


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

    expected_output_1 = [
        {
            "attributes" : "nc",
            "signatures": [
                'def rbit : AArch64Builtin<"unsigned int (unsigned int)">;',
                'def rbit64 : AArch64Builtin<"uint64_t (uint64_t)">;',
                'def cls : AArch64Builtin<"unsigned int (uint32_t)">;',
                'def cls64 : AArch64Builtin<"unsigned int (uint64_t)">;',
                'def clz : AArch64Builtin<"unsigned int (uint32_t)">;',
                'def clz64 : AArch64Builtin<"unsigned int (uint64_t)">;',
            ]
        },
    ]
    assert translate_block(blocks[1]) == expected_output_1

    expected_output_0 = [
        {
            "attributes": "t",
            "signatures": [
                'def ldrex : AArch64Builtin<"void (...)">;',
                'def ldaex : AArch64Builtin<"void (...)">;',
                'def strex : AArch64Builtin<"int (...)">;',
                'def stlex : AArch64Builtin<"int (...)">;',
            ]
        },
        {
            "attributes": "",
            "signatures": [
                'def clrex : AArch64Builtin<"void ()">;',
            ]
        },
    ]
    assert translate_block(blocks[0]) == expected_output_0


def test_a_block_is_translated_and_grouped_by_attributes_and_features():
    filepath = "test_data/TargetBuiltinBlocks.def"
    blocks = process_file(filepath)

    expected_output_0 = [
        {
            "attributes": "t",
            "features": "mte",
            "signatures": [
                'def irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;',
                'def addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;',
                'def gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;',
                'def ldg : AArch64TargetBuiltin<"void * (void *)">;',
            ],
        },
    ]
    assert translate_block(blocks[0]) == expected_output_0

    expected_output_1 = [
        {
            "attributes": "nc",
            "features": "v8.3a",
            "signatures": [
                'def jcvt : AArch64TargetBuiltin<"int32_t (double)">;',
            ]
        }
    ]
    assert translate_block(blocks[1]) == expected_output_1

    expected_output_2 = [{
        "attributes": "",
        "features": "mte,mops",
        "signatures": [
            'def mops_memset_tag : AArch64TargetBuiltin<"void * (void *, int, size_t)">;',
        ]
    }]
    assert translate_block(blocks[2]) == expected_output_2

    expected_output_3 = [
        {
            "attributes": "nc",
            "signatures": [
                'def rsr : AArch64Builtin<"unsigned int (char const *)">;',
                'def rsr64 : AArch64Builtin<"uint64_t (char const *)">;',
                'def rsrp : AArch64Builtin<"void * (char const *)">;',
                'def wsr : AArch64Builtin<"void (char const *, unsigned int)">;',
                'def wsr64 : AArch64Builtin<"void (char const *, uint64_t)">;',
                'def wsrp : AArch64Builtin<"void (char const *, void const *)">;',
            ],
        },
        {
            "attributes": "nc",
            "features": "d128",
            "signatures": [
                'def rsr128 : AArch64TargetBuiltin<"__uint128_t (char const *)">;',
                'def wsr128 : AArch64TargetBuiltin<"void (char const *, __uint128_t)">;',
            ],
        },
    ]
    assert translate_block(blocks[3]) == expected_output_3

def test_a_block_is_translated_and_grouped_by_attributes_and_langs():
    filepath = "test_data/LangBuiltinBlocks.def"
    blocks = process_file(filepath)

    expected_output_0 = [
        {
            "attributes": "nc",
            "lang": "ALL_MS_LANGUAGES",
            "signatures": [
                'def __dmb : AArch64NoPrefixLangBuiltin<"void (unsigned int)">;',
                'def __dsb : AArch64NoPrefixLangBuiltin<"void (unsigned int)">;',
            ],
        },
        {
            "attributes": "",
            "lang": "ALL_MS_LANGUAGES",
            "signatures": [
                'def __yield : AArch64NoPrefixLangBuiltin<"void ()">;',
                'def __wfe : AArch64NoPrefixLangBuiltin<"void ()">;',
                'def __wfi : AArch64NoPrefixLangBuiltin<"void ()">;',
            ],
        },
    ]
    assert translate_block(blocks[0]) == expected_output_0


def test_a_block_is_translated_and_grouped_by_attributes_lang_headers():
    filepath = "test_data/TargetHeaderBuiltin.def"
    blocks = process_file(filepath)

    expected_output_0 = [
        {
            "attributes": "nh",
            "lang": "ALL_MS_LANGUAGES",
            "header": "intrin.h",
            "features": "",
            "signatures": [
                'def _BitScanForward : AArch64NoPrefixTargetLibBuiltin<"unsigned char (msuint32_t *, msuint32_t)">;',
                'def _BitScanReverse : AArch64NoPrefixTargetLibBuiltin<"unsigned char (msuint32_t *, msuint32_t)">;',
                'def _InterlockedExchangeAdd_acq : AArch64NoPrefixTargetLibBuiltin<"msint32_t (msint32_t volatile *, msint32_t)">;',
                'def _InterlockedExchangeAdd_rel : AArch64NoPrefixTargetLibBuiltin<"msint32_t (msint32_t volatile *, msint32_t)">;',
            ],
        },
    ]
    assert translate_block(blocks[0]) == expected_output_0


def test_attributes_correctly_formatted_into_a_string():
    expected = "[NoThrow, Const]"
    assert convert_attr_to_str("nc") == expected

    assert convert_attr_to_str("") == ""


def test_signatures_correctly_formatted_into_a_string():
    input = [
        'def rbit : AArch64Builtin<"unsigned int (uint)">;',
        'def rbit64 : AArch64Builtin<"uint64_t (uint64_t)">;',
        'def cls : AArch64Builtin<"unsigned int (uint32_t)">;',
        'def cls64 : AArch64Builtin<"unsigned int (uint64_t)">;',
        'def clz : AArch64Builtin<"unsigned int (uint32_t)">;',
        'def clz64 : AArch64Builtin<"unsigned int (uint64_t)">;',
    ]

    expected_rbit = '\tdef rbit : AArch64Builtin<"unsigned int (uint)">;\n'
    expected_rbit64 = '\tdef rbit64 : AArch64Builtin<"uint64_t (uint64_t)">;\n'
    expected_cls = '\tdef cls : AArch64Builtin<"unsigned int (uint32_t)">;\n'
    expected_cls64 = '\tdef cls64 : AArch64Builtin<"unsigned int (uint64_t)">;\n'
    expected_clz = '\tdef clz : AArch64Builtin<"unsigned int (uint32_t)">;\n'
    expected_clz64 = '\tdef clz64 : AArch64Builtin<"unsigned int (uint64_t)">;\n'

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

    expected_output_0 = 'let Attributes = [CustomTypeChecking] in {\n\tdef ldrex : AArch64Builtin<"void (...)">;\n\tdef ldaex : AArch64Builtin<"void (...)">;\n\tdef strex : AArch64Builtin<"int (...)">;\n\tdef stlex : AArch64Builtin<"int (...)">;\n}\n\ndef clrex : AArch64Builtin<"void ()">;\n\n'
    assert convert_attr_sig_mapping_to_strings(input_0) == expected_output_0

    expected_output_1 = 'let Attributes = [NoThrow, Const] in {\n\tdef rbit : AArch64Builtin<"unsigned int (unsigned int)">;\n\tdef rbit64 : AArch64Builtin<"uint64_t (uint64_t)">;\n\tdef cls : AArch64Builtin<"unsigned int (uint32_t)">;\n\tdef cls64 : AArch64Builtin<"unsigned int (uint64_t)">;\n\tdef clz : AArch64Builtin<"unsigned int (uint32_t)">;\n\tdef clz64 : AArch64Builtin<"unsigned int (uint64_t)">;\n}\n\n'
    assert convert_attr_sig_mapping_to_strings(input_1) == expected_output_1

def test_groups_of_attributes_features_and_signatures_correctly_formatted_into_strings():
    filepath = "test_data/TargetBuiltinBlocks.def"
    blocks = process_file(filepath)
    input_0 = translate_block(blocks[0])
    input_4 = translate_block(blocks[4])

    expected_output_0 = 'let Attributes = [CustomTypeChecking], Features = "mte" in {\n\tdef irg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;\n\tdef addg : AArch64TargetBuiltin<"void * (void *, unsigned int)">;\n\tdef gmi : AArch64TargetBuiltin<"unsigned int (void *, unsigned int)">;\n\tdef ldg : AArch64TargetBuiltin<"void * (void *)">;\n}\n\n'
    assert convert_attr_sig_mapping_to_strings(input_0) == expected_output_0

    # might want to test the 4th block in TargetBuiltin #TODO nice to have
    expected_output_4 = 'def crc32b : AArch64TargetBuiltin<"unsigned int (unsigned int, unsigned char)"> {\n\tlet Attributes = [Nothrow, Const];\n\tlet Features = "crc";\n}\n\n'
    #assert convert_attr_sig_mapping_to_strings(input_4) == expected_output_4

#TODO go through examples and add more prototypes to the map
#TODO need to work with TARGET_BUILTIN, LANGBUILTIN, TARGET_HEADER_BUILTIN (the name uses a different prefix)

def test_groups_of_attributes_lang_and_signatures_correctly_formatted_into_strings():
    filepath = "test_data/LangBuiltinBlocks.def"
    blocks = process_file(filepath)
    input_0 = translate_block(blocks[0])

    expected_output_0 = 'let Attributes = [NoThrow, Const], Languages = "ALL_MS_LANGUAGES" in {\n\tdef __dmb : AArch64NoPrefixLangBuiltin<"void (unsigned int)">;\n\tdef __dsb : AArch64NoPrefixLangBuiltin<"void (unsigned int)">;\n}\n\nlet Languages = "ALL_MS_LANGUAGES" in {\n\tdef __yield : AArch64NoPrefixLangBuiltin<"void ()">;\n\tdef __wfe : AArch64NoPrefixLangBuiltin<"void ()">;\n\tdef __wfi : AArch64NoPrefixLangBuiltin<"void ()">;\n}\n\n'
    assert convert_attr_sig_mapping_to_strings(input_0) == expected_output_0

def test_groups_of_attributes_header_lang_features_and_signatures_correctly_formatted_into_strings():
    filepath = "test_data/TargetHeaderBuiltin.def"
    blocks = process_file(filepath)
    input_0 = translate_block(blocks[0])

    expected_output_0 = 'let Attributes = [NoThrow, RequireDeclaration], Languages = "ALL_MS_LANGUAGES", Header = "intrin.h" in {\n\tdef _BitScanForward : AArch64NoPrefixTargetLibBuiltin<"unsigned char (msuint32_t *, msuint32_t)">;\n\tdef _BitScanReverse : AArch64NoPrefixTargetLibBuiltin<"unsigned char (msuint32_t *, msuint32_t)">;\n\tdef _InterlockedExchangeAdd_acq : AArch64NoPrefixTargetLibBuiltin<"msint32_t (msint32_t volatile *, msint32_t)">;\n\tdef _InterlockedExchangeAdd_rel : AArch64NoPrefixTargetLibBuiltin<"msint32_t (msint32_t volatile *, msint32_t)">;\n}\n\n'
    assert convert_attr_sig_mapping_to_strings(input_0) == expected_output_0

def test_successfully_write_translation_to_file():
    source = "test_data/BuiltinsAArch64_latest_march.def"
    destination = "test_output/latest_march.td"
    translate_from_and_write_to(source, destination)


# MORE TESTS ON THE STRANGE PROTOTYPES
#TARGET_HEADER_BUILTIN(_InterlockedDecrement16_rel, "ssD*",     "nh", INTRIN_H, ALL_MS_LANGUAGES, "")
#TARGET_HEADER_BUILTIN(_InterlockedDecrement_acq,   "NiNiD*",   "nh", INTRIN_H, ALL_MS_LANGUAGES, "")
# TODO the flipping only happens to D and C. D appears quite often, so maybe try to get the code to process it

# Notes
'''
The top of the original file explains what the additional fields mean.
Use the BuiltinBase file to find out what the lang and feature items look like
Take a look at previous examples to figure out how to incorporate feature and lang items into the translation
Manually translate a few and verify with Kai at the next session
'''