def min_coins(amount, coins):
    if amount == 0:
        return 0
    
    dp = [float('inf')] * (amount + 1)
    dp[0] = 0
    
    for i in range(1, amount + 1):
        for coin in coins:
            if i - coin >= 0:
                dp[i] = min(dp[i], dp[i - coin] + 1)
                
    return dp[amount] if dp[amount] != float('inf') else -1

if __name__ == "__main__":
    print(min_coins(11, [1, 2, 5]))
    print(min_coins(3, [2]))
    print(min_coins(0, [1]))
    print(min_coins(27, [1, 5, 10, 25]))
    print(min_coins(6, [1, 3, 4]))
