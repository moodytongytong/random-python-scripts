from tools import translate_prototype

def test_translate_prototype_lower_case():
    assert translate_prototype("v.") == "void (...)"
    assert translate_prototype("i.") == "int (...)"

def test_translate_prototype_with_upper_case():
    assert translate_prototype("UiUi") == "uint (uint)"


#def test_translate_attributes():
