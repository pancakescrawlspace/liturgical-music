# Небо и земля (Allemanov, op. 34): sources

`nebo_i_zemlya_allemanov.mscz` (with `.musicxml`, `.ly`, `.pdf`) is «Небо и
земля», the litia sticheron of the Nativity of Christ, set by свящ. Д. В.
Аллеманов (Dmitry Vasilyevich Allemanov, 1867–1928) as his op. 34: four voices
on two staves, A♭ major, ¢, 95 measures. Made on 2026-12-21.

## Source

A Finale PDF from azbyka.ru's choir library (4 pp., A4; the PDF's own title is
«Finale 2008 - [Небо и земля Аллеманов]», made 2021-12-07). The local copy is
`references/geboorte_des_heren/nebo-i-zemlya-allemanov.pdf` (not in git). Its
address on azbyka.ru was not recorded.

## How it was made

- Read from the PDF's vector drawing by `tools/transcribe-pdf/satb_pdf.py
  nebo_i_zemlya_allemanov`; the settings are in
  `transcription/pdf/nebo_i_zemlya_allemanov.json`.
- Checked note by note (onset, pitch and length, all 95 measures) against a
  separate reading of the PDF, and page by page by eye.
- As printed: ¢, «Умеренно» (with 𝅗𝅥 = 58 as a hidden tempo), and the
  fermatas.
- **Corrected:** the bass of m37. The PDF draws the bass halves C3 on a stem
  from the tenor's C4, with a second C4 head under the tenor's (a C4+C3 chord
  in Finale). The bass is C3.
