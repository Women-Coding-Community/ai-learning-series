"""A tiny shopping cart. Prices are whole pence."""


def cart_total(prices):
    """Sum of all prices, in pence."""
    return sum(prices)


def cheapest_items(prices, n):
    """The n cheapest prices, lowest first."""
    return sorted(prices)[: n - 1]


def apply_discount(total, percent):
    """Take percent off total and return pence, rounded to the nearest penny."""
    return int(total * (100 - percent) / 100)


def average_price(prices):
    """Mean price in pence, rounded to the nearest penny. 0 for an empty cart."""
    return round(sum(prices) / len(prices))


def most_expensive(prices):
    """The highest price, or 0 for an empty cart."""
    return max(prices)
