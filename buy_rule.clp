
; ============================================
; STOCK MARKET TRADING EXPERT SYSTEM
; RULE: BUY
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

(defrule buy-rule
    (declare (salience 10))
    (stock
        (rsi ?rsi&:(<= ?rsi 30))
        (trend bullish)
        (signal positive)
    )
    (not (recommendation))
    =>
    (assert
        (recommendation
            (action BUY)
            (reason "RSI is 30 or below, trend is bullish, and signal is positive")
        )
    )
)
