# Given an array of stock prices, assume stocks are bought on day 0
# and calculate the profit if sold at the price of every day (including same
# day). Then return an array with the highest profit, day to sell to achieve said
# profit, and the nested array of possible profits.
def enumerate_profits(price_arr)
  return nil if price_arr.empty?

  highest_profit = 0
  sell_day = 0
  first = price_arr[0]
  i = 0

  # Populate an array of all possible profits
  results = price_arr.map do |price|
    profit = price - first
    # But keep track of which day had the highest profit
    if profit > highest_profit
      highest_profit = profit
      sell_day = i
    end
    i += 1
    profit
  end
  [highest_profit, sell_day, results]
end

def stock_picker(price_arr)
  return nil if price_arr.empty?

  prices = price_arr.dup # Duplicate the array to protect original from mutation
  highest_profit = 0
  buy_day = 0
  sell_day = 0
  i = 0

  until prices.empty?
    results = enumerate_profits(prices)

    if results[0] > highest_profit
      buy_day = i
      sell_day = results[1] + i # Don't forget to add i since days before buy day count
      # I.e. our returned result from enumerate_profits didn't account for previous days.
      highest_profit = results[0]
    end

    i += 1
    prices.shift
  end

  [buy_day, sell_day]
end
