# TJH brand guide for the Volunteer Hub build

Official TJH logos and colour palettes (supplied by Kevin, 17 Nov 2026) and the font guide. Files are in
[assets/brand/](../assets/brand/). Use these, not Lovable's defaults or Trav's current colours, unless the
two of you decide otherwise.

## Logos

| File | Use |
|---|---|
| [tjh-logo-lapis-333399.png](../assets/brand/tjh-logo-lapis-333399.png) | Logo in Lapis Lazuli, on white or light backgrounds |
| [tjh-logo-white-FFFFFF.png](../assets/brand/tjh-logo-white-FFFFFF.png) | White logo, on Lapis Lazuli or dark backgrounds |

Both are 1080 x 1080 PNG with transparent backgrounds.

## Colours

Four brand colours, from the "Brand standardization: design brief" palette sheets in assets/brand/:

| Name | Hex | Suggested role in the Hub (Draft (Claude)) |
|---|---|---|
| Lapis Lazuli | #333399 | Primary: header, buttons, links, headings |
| Deep Saffron | #FF9933 | Accent: calls to action, highlights |
| Sunglow | #FFCC33 | Accent: notices, "away" status |
| Mute Green | #99CC99 | Accent: success, "active" status |
| Text black | #231F20 | Body text (the black used on the palette sheets) |

Tints and shades from the sheets (lightest and darkest useful ones):
- Lapis Lazuli: lighter 3838A8, 4646C1, 5454C6, 7272D0, 8F8FDA, ADADE4, CACAED, D9D9F2, F6F6FC;
  darker 2F3188, 29297C, 24246D, 1F1F5E, 1A1A4F, 161641, 111132, 0C0C23, 070715, 020206.
- Deep Saffron: lighter FFA347, FFAD5A, FFB66E, FFC081, FFCA95, FFD4A9, FFDEBC, FFE7D0, FFF1E4, FFFBF7;
  darker FFC71F, FF850C, F77C00, E47200, D06800, BC5E00, A95400, 814100, 5A2D00, 1F1000.
- Sunglow: lighter FFD147, FFD65A, FFDB6E, FFE081, FFE595, FFE9A9, FFEEBC, FFF3D0, FFF8E4, FFFDF7;
  darker FFC71F, FFC20C, F7B900, E4AB00, D09C00, BC8D00, A97F00, 957000, 5A4400, 1F1800.
- Mute Green: 58AB58, 72B872, 8CC58C, base, A6D3A6, B3D9B3, C0E0C0, CDE6CD, DAEDDA, E7F3E7, F5FAF5;
  darker 8CC58C, 72B872, 65B265, 50A050, 438543, 366B36, 295129, 1B371B, 0E1D0E, 010301.

(Hex values read from the palette images; check against the sheets if a value looks off.)

## Text on colour (contrast checked by script, WCAG AA needs 4.5 for body text)

| Background | Black #231F20 | White | Lapis #333399 |
|---|---|---|---|
| Lapis Lazuli #333399 | 1.6 (no) | 10.1 (yes) | n/a |
| Deep Saffron #FF9933 | 7.7 (yes) | 2.1 (no) | 4.8 (yes) |
| Sunglow #FFCC33 | 10.8 (yes) | 1.5 (no) | 6.7 (yes) |
| Mute Green #99CC99 | 8.9 (yes) | 1.8 (no) | 5.5 (yes) |
| White #FFFFFF | 16.3 (yes) | n/a | 10.1 (yes) |

Rule of thumb: white text only on Lapis; black or Lapis text on Saffron, Sunglow and Green.

## Fonts

- Primary: Lato. [Google Fonts: Lato](https://fonts.google.com/specimen/Lato)
- Secondary: Poppins. [Google Fonts: Poppins](https://fonts.google.com/specimen/Poppins)
- Montserrat instead of Poppins if browser-agnostic is needed. [Google Fonts: Montserrat](https://fonts.google.com/specimen/Montserrat)

Which font goes where (body vs headings) is not specified in the guide. Draft (Claude): Lato for body
text and UI, Poppins for headings.
