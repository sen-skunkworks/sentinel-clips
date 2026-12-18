def page_info(total_items, page_size):
    if page_size <= 0:
        raise ValueError("page_size must be greater than 0")
    
    if total_items == 0:
        return (0, 0)
    
    number_of_pages = (total_items + page_size - 1) // page_size
    items_on_last_page = total_items % page_size
    if items_on_last_page == 0:
        items_on_last_page = page_size
        
    return (number_of_pages, items_on_last_page)

if __name__ == "__main__":
    test_cases = [
        (101, 10),
        (100, 10),
        (0, 10),
        (1, 10)
    ]
    
    for total, size in test_cases:
        pages, last_items = page_info(total, size)
        print(f"Total: {total}, Size: {size} -> Pages: {pages}, Items on last page: {last_items}")
        
    total = 101
    size = 10
    pages, _ = page_info(total, size)
    last_page_index = pages - 1
    first_item_index = last_page_index * size
    last_item_index = total - 1
    print(f"For {total} items, size {size}: last page index range is {first_item_index} to {last_item_index}")
