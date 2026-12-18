from tempconv import f_to_c, c_to_f, c_to_k

def test_f_to_c():
    assert f_to_c(-40) == -40
    assert f_to_c(32) == 0
    assert f_to_c(212) == 100

def test_c_to_f():
    assert c_to_f(-40) == -40
    assert c_to_f(0) == 32
    assert c_to_f(100) == 212

def test_c_to_k():
    assert c_to_k(0) == 273.15
    assert c_to_k(-273.15) == 0

if __name__ == "__main__":
    test_f_to_c()
    test_c_to_f()
    test_c_to_k()
    print("All tests passed successfully.")
