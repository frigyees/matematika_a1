# Matematika A1

Digitalizált jegyzetek az ÉMK Matematika A1m és a KJK Matematika A1a
tárgyakhoz, Sándor Csaba előadásjegyzetei alapján.

## Fordítás

LuaLaTeX-szel és XeLaTeX-szel lehet compile-olni. Kell a `TeX Gyre Pagella`
betűtípus, illetve Babel, Polyglossia és kötőjelezés magyarul, pl.
`texlive-langeuropean` Arch Linux-on. Kell még `pgfplots`, `tikz`, `mdframed`,
`polyglossia` és `icomma`.

```sh
latexmk                                # minden téma
latexmk src/02-komplex-szamok.tex      # egyetlen téma
latexmk -pvc src/02-komplex-szamok.tex # folyamatos újrafordítás
latexmk -c                             # segédfájlok törlése
latexmk -C                             # segédfájlok és PDF-ek törlése
```

## Elrendezés

- `lib/macros.tex`: makrók, jelölések, stb...
- `lib/preamble.tex`: package-ek, környezetek, stb...
- `src/NN-cím.tex`: forrásfájlok témánként

## Digitalizálás pontossága

A tartalom a kézírásos jegyzetet követi. A matematikai hibák javítva vannak, a
javítás a fejlécben fel van jegyezve. Minden más pontosan a kéziratot követi.
