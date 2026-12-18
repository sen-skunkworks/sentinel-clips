def merge_busy(intervals):
    if not intervals:
        return [], 0
    
    sorted_intervals = sorted(intervals, key=lambda x: x[0])
    
    merged = []
    for current in sorted_intervals:
        if not merged:
            merged.append(current)
        else:
            prev_start, prev_end = merged[-1]
            curr_start, curr_end = current
            
            if curr_start <= prev_end:
                merged[-1] = (prev_start, max(prev_end, curr_end))
            else:
                merged.append(current)
                
    total_minutes = sum(end - start for start, end in merged)
    return merged, total_minutes

if __name__ == "__main__":
    test_intervals = [(540, 600), (570, 630), (630, 660), (700, 720), (710, 715)]
    merged, total = merge_busy(test_intervals)
    print(merged)
    print(total)
