# Reading skin reports

## skin_understand

`front` and `back` are 16x32 pictures (14x32 for slim arms) with the overlay drawn over the base. Rows 0-7 are
the head, 8-19 the body and arms, 20-31 the legs. On the front view the player's right arm and leg are on your
left. Letters map to colours in `legend` (hex and a colour name); `.` is transparent. `parts` gives each body
part's main colours and how much of it is covered by the 3D overlay (hat, jacket, sleeves, pants).
