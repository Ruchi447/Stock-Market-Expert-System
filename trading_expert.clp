
; ============================================
; STOCK MARKET TRADING EXPERT SYSTEM
; Final CLIPS Knowledge Base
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

; --------------------------------------------
; RULE 1: BUY
; --------------------------------------------

(defrule buy-rule
    (declare (salience 10))
    (stock
        (rsi ?rsi&:(<= ?rsi 30))
        (trend bullish)
        (signal positive))
    (not (recommendation))
    =>
    (assert
        (recommendation
            (action BUY)
            (reason "Low RSI, bullish trend, and positive signal")))
)

; --------------------------------------------
; RULE 2: SELL
; --------------------------------------------

(defrule sell-rule
    (declare (salience 10))
    (stock
        (rsi ?rsi&:(>= ?rsi 70))
        (trend bearish)
        (signal negative))
    (not (recommendation))
    =>
    (assert
        (recommendation
            (action SELL)
            (reason "High RSI, bearish trend, and negative signal")))
)

; --------------------------------------------
; RULE 3: HOLD
; --------------------------------------------

(defrule hold-rule
    (declare (salience -10))
    (stock)
    (not (recommendation))
    =>
    (assert
        (recommendation
            (action HOLD)
            (reason "BUY or SELL conditions are not fully satisfied")))
)
