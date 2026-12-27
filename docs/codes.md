# Codes that a player can enter

None found. The one table that looks like buttons (`$01786A`, read at `$0175F2`) holds one word per stage used in a multiplication: not a code.
The tests of the raw pads at `$00C1C8` and `$022626` only look for a button that skips a screen. The search covers the whole traced program,
enemy routines included (step 5 done).
Every caller of the two pad readers (`$0074A0`, `$007536`) was looked at: play, menus, screens to skip and the debug tools, no sequence of buttons.
