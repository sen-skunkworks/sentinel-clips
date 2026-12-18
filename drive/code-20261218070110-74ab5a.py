import csv
import io

output = io.StringIO()
writer = csv.writer(output, lineterminator='\n')
writer.writerow(['code', 'phone', 'reference'])
writer.writerow(['000123', '+00442079460018', '9007199254740993'])
writer.writerow(['001E5', '+1-202-555-0100', '2026-02-03'])
writer.writerow(['0000', '0049-30-901820', '1.50'])

with open('output.csv', 'w', newline='', encoding='utf-8') as f:
    f.write(output.getvalue())
