
; ============================================
; STOCK MARKET TRADING EXPERT SYSTEM
; RULE: SELL
; ============================================

(deftemplate stock
    (slot rsi (type NUMBER) (range 0 100))
    (slot trend (type SYMBOL)
        (allowed-values bullish bearish neutral))
    (slot signal (type SYMBOL)
        (allowed-values positive negative neutral))
)

(deftemplate recommendation
    (slot action (type SYMBOL)
        (allowed-values BUY SELL HOLD))
    (slot reason (type STRING))
)

(defrule sell-rule
    (declare (salience 10))
    (stock
        (rsi ?rsi&:(>= ?rsi 70))
        (trend bearish)
        (signal negative)
    )
    (not (recommendation))
    =>
    (assert
        (recommendation
            (action SELL)
            (reason "RSI is 70 or above, trend is bearish, and signal is negative")
        )
    )
)
