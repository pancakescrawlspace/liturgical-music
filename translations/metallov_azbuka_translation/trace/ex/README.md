# The reading exercises (pp. 98–127)

Made from page images of the print (`pg/p-NNN.jpg`, 1145 pixels wide, page of the print + 11). Run from the
folder above `ex/`:

1. `trline.py PAGE…`: traces the neumes of each line and names the cinnabar marks (`train.py` makes the model it
   uses); corrections by hand are in `fix.json`, `patch.json` and `names.json`.
2. `align.py`: puts the syllables of `text.txt` in their places under the neumes (`ovx.json`: by hand).
3. `mkex.py`: writes `img/ex.json`; `mkpart3.py`: writes `part3.typ` from `text.txt` and the English in `en.txt`.
4. Checks: `proof.py` (each line of the print above ours), `resid.py` and `faint.py` (ink not accounted for),
   `dups.py` (marks found twice), `zoom.py`.
