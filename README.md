# Low Cortisol Puzzle

A calm jigsaw puzzle that runs in the browser, with 11 famous paintings or your own photo.

**Play it here:** https://novavyr.itch.io/low-cortisol-puzzle

![The puzzle being played](<Screenshot/Screenshot Game 3.png>)

## Features

- Four levels, from 9 to about 64 pieces
- Works with mouse and touch, on phone, tablet, and computer
- Guide picture and edge pieces filter
- Progress is saved in the browser, so you can continue later
- Three themes and two languages (English and Indonesian)

## Run it on your computer

The game is plain HTML, CSS, and JavaScript in one file, `index.html`. It needs a small local server, because browsers block the pictures when the file is opened directly.

- Windows: double-click `Nyalakan Game.bat` (needs Python)
- Or run `python -m http.server 8000` in this folder, then open http://localhost:8000

## Folders

- `Asset`: pictures and fonts used by the game
- `Lukisan Asli`: the paintings in full size, not used by the game
- `Sampul`: the cover image and its FigCraft file
- `Catatan`: development notes, in Indonesian

## Credits

The paintings are by Leonardo da Vinci, Vincent van Gogh, Katsushika Hokusai, Johannes Vermeer, Edvard Munch, Sandro Botticelli, Gustav Klimt, Wassily Kandinsky, Claude Monet, and Grant Wood.

The fonts are Inter and Manrope, under the SIL Open Font License. The license text is next to each font.

Made with the help of AI. Idea, design direction, and testing by NovaVyr.
