from src.cart import (
    apply_discount,
    average_price,
    cart_total,
    cheapest_items,
    most_expensive,
)


def test_total_of_items():
    assert cart_total([250, 300, 150]) == 700


def test_total_of_empty_cart_is_zero():
    assert cart_total([]) == 0


def test_cheapest_items_returns_n():
    assert cheapest_items([500, 100, 300, 200], 2) == [100, 200]


def test_discount_whole_pence():
    assert apply_discount(1000, 10) == 900


def test_discount_rounds_to_nearest_penny():
    # 995 * 0.85 = 845.75 pence, which rounds to 846, not 845
    assert apply_discount(995, 15) == 846


def test_average_price():
    assert average_price([100, 200, 300]) == 200


def test_average_of_empty_cart_is_zero():
    assert average_price([]) == 0


def test_most_expensive_of_empty_cart_is_zero():
    assert most_expensive([]) == 0
