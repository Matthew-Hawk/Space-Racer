# Balancing

Prototype baseline is three hull points, one forward weapon and one Scout type. GameSession.swift defines a 0.30-second shot interval, 1.65-second formation interval, 1.25 seconds of damage protection, 100 points per Scout and 1.15× drag sensitivity. Tune drag sensitivity, hitbox inset, invulnerability duration, shot interval, Scout spacing and scroll speed together. First verify that a player can steer across the field one-handed and distinguish a damaging contact from a near miss.

Later, raise velocity with active elapsed time and cap approach speed using measured dodge time on the smallest supported screen. Centralize velocity caps, score rewards, combo windows, encounter cooldowns and power-up durations. Revisit values after owner playtests.
