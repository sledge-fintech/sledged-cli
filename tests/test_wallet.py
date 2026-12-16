def test_balance():
    from sled.wallet import balance
    assert balance() == "0"
