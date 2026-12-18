import math
from collections import Counter

def summarize(entries):
    total = len(entries)
    if total == 0:
        return {"total": 0, "error_rate": 0.0, "p95": 0, "top": None}
    
    errors = sum(1 for _, status, _ in entries if status >= 500)
    error_rate = round((errors / total) * 100, 1)
    
    latencies = sorted(entry[2] for entry in entries)
    p95_rank = math.ceil(0.95 * total)
    p95_index = max(0, min(p95_rank - 1, total - 1))
    p95 = latencies[p95_index]
    
    endpoint_counts = Counter(entry[0] for entry in entries)
    max_count = max(endpoint_counts.values())
    top_candidates = [ep for ep, count in endpoint_counts.items() if count == max_count]
    top = sorted(top_candidates)[0]
    
    return {
        "total": total,
        "error_rate": error_rate,
        "p95": p95,
        "top": top
    }

if __name__ == "__main__":
    sample_entries = [
        ("/a", 200, 10), ("/a", 200, 20), ("/a", 500, 30), ("/a", 200, 40),
        ("/a", 200, 50), ("/a", 200, 60), ("/a", 200, 70), ("/a", 200, 80),
        ("/b", 200, 90), ("/b", 200, 100), ("/b", 503, 110), ("/b", 200, 120),
        ("/b", 200, 130), ("/b", 200, 140), ("/b", 200, 150), ("/b", 200, 160),
        ("/c", 200, 170), ("/c", 500, 180), ("/c", 200, 190), ("/c", 200, 1000)
    ]
    
    res = summarize(sample_entries)
    print(f"total={res['total']}")
    print(f"error_rate={res['error_rate']}")
    print(f"p95={res['p95']}")
    print(f"top={res['top']}")
