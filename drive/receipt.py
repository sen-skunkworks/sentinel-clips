from decimal import Decimal, ROUND_HALF_UP

items = [Decimal('19.99'), Decimal('0.10'), Decimal('0.20')]
subtotal = sum(items)

tax_rate = Decimal('0.08875')
raw_tax = subtotal * tax_rate
tax = raw_tax.quantize(Decimal('0.01'), rounding=ROUND_HALF_UP)

total = subtotal + tax

print(f"Subtotal: {subtotal:.2f}")
print(f"Tax: {tax:.2f}")
print(f"Total: {total:.2f}")
print(Decimal('0.1') + Decimal('0.2'))
