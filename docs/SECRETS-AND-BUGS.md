# Secrets and bugs

## The pause cheat

![the cheat](imagenes/gif_trampa.gif)

Pause the game with **P** and press **K, L, M and N together**, and nothing else (`trampa`, 0x437F). The aerial turns red. When you go on, **the enemy fighter's shots no longer bring planes down**.

It does not protect you from the missiles against the ship, nor from crashing. If you pause again it is lost and has to be repeated. **Only the Japanese version has it**: the European one does not.

## The hidden sign

At the beginning of the cartridge, where nobody sees it:

    Flight Deck II, Japanese ROM version
    (C) Copyright The Bytebusters
    and Aackosoft International b.v.
    The Netherlands
    Written by Ben Kokx
    ROM version release 1.01, 5th november 1986

## Always the same two islands

The map is chosen by adding 1 or 2 to the previous one, and at power-on the previous one is 0. So the first game is always on **1** or **2**.

## The game that cannot be won

You lose if both bombers fall, or if you have dropped all four bombs. But if one **falls with its bombs on board** and the other has already used its own, you have no bombs left and the game does not notice: it goes on until twelve. We checked it by changing the memory.

## At ten the sun comes out

The weather gets worse hour by hour, but only the last digit is looked at. At 10 you get the weather of 0 again, and at 11 that of 1.

## Leftovers

- On going to the islands, it loads a screen from the wrong address: what is there is the colours of the scout's photo. You do not see it, because the right one covers it at once.
- During take-off it prepares some numbers it never gets to paint.
- Thirteen pieces of program that nobody reaches.
- 768 bytes of a screen that nobody reads.
