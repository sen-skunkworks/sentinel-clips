import heapq

def merge_sorted(lists):
    min_heap = []
    for i, l in enumerate(lists):
        if l:
            heapq.heappush(min_heap, (l[0], i, 0))
    
    result = []
    while min_heap:
        val, list_idx, element_idx = heapq.heappop(min_heap)
        result.append(val)
        
        next_idx = element_idx + 1
        if next_idx < len(lists[list_idx]):
            heapq.heappush(min_heap, (lists[list_idx][next_idx], list_idx, next_idx))
            
    return result

if __name__ == "__main__":
    print(merge_sorted([[1,4,9],[2,3,10],[]]))
    print(merge_sorted([[5],[5,5],[-1,0]]))
    print(merge_sorted([]))
