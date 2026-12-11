
; ============================================
; STOCK MARKET TRADING EXPERT SYSTEM
; RULE: HOLD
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

; BUY has priority when all BUY conditions are met.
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
            (reason "Low RSI, bullish trend, and positive signal")
        )
    )
)

; SELL has priority when all SELL conditions are met.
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
            (reason "High RSI, bearish trend, and negative signal")
        )
    )
)

; HOLD applies if no BUY or SELL rule matched.
(defrule hold-rule
    (declare (salience -10))
    (stock)
    (not (recommendation))
    =>
    (assert
        (recommendation
            (action HOLD)
            (reason "BUY or SELL conditions are not fully satisfied")
        )
    )
)
