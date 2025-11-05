def stock_picker(stock_prices)
    max_profit = 0
    sell_day = buy_day = 0

    stock_prices.each_with_index do |buy_price, buy_index|
        (buy_index + 1...stock_prices.length).each do |sell_index|
            sell_price = stock_prices[sell_index]
            profit = sell_price - buy_price

            if max_profit < profit
                max_profit = profit
                sell_day = sell_index
                buy_day = buy_index
            end
        end
    end
    p [buy_day, sell_day]
end

stock_picker([43,355,32,35,255,231])
stock_picker([17,3,6,9,15,8,6,1,10])