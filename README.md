# RTL Chess Lab

### [▶ Play Chess](https://venkatamanojk.github.io/RTL-Chess-Lab/#play)　·　[Start learning](https://venkatamanojk.github.io/RTL-Chess-Lab/#learn)　·　[Open the verification lab](https://venkatamanojk.github.io/RTL-Chess-Lab/#verify)

Play a game with a friend on one device, then explore the digital logic behind a move. The lab runs in your browser. No installation or GitHub account is required.

[![Open the chessboard. RTL Chess Lab includes two-player chess, interactive circuits, a SystemVerilog editor and verification exercises.](chess-lab.jpg)](https://venkatamanojk.github.io/RTL-Chess-Lab/#play)

## Try it in one minute

1. Open **[Play Chess](https://venkatamanojk.github.io/RTL-Chess-Lab/#play)** and move the white knight from **g1** to **f3**.
2. Select **Signals**. The destination is `010101`. Counting from zero, rank 3 is 2 (`010`) and file f is 5 (`101`). Join the two groups to get the six-bit address.
3. Open **[Verify](https://venkatamanojk.github.io/RTL-Chess-Lab/#verify)** and choose **Ignore friendly pieces**. Test 02 shows why the knight must stay on g1 when its own pawn occupies e2.

## Choose a starting point

| Open | What you can do |
| --- | --- |
| [Play Chess](https://venkatamanojk.github.io/RTL-Chess-Lab/#play) | Play both sides on one board, inspect moves and export a PGN. |
| [Learn](https://venkatamanojk.github.io/RTL-Chess-Lab/#learn) | Work through 30 lessons, from a single bit to a verification scoreboard. |
| [Circuits](https://venkatamanojk.github.io/RTL-Chess-Lab/#circuits) | Explore gates, a multiplexer, a register, a decoder and a finite state machine. Complete five coding assignments. |
| [Live lab](https://venkatamanojk.github.io/RTL-Chess-Lab/#lab) | Fix three RTL bugs, run 8,192 input combinations and inspect the waveform. |
| [Verify](https://venkatamanojk.github.io/RTL-Chess-Lab/#verify) | Inject faults, generate repeatable test cases and compare assertion results with functional coverage. Trace the roles of a UVM environment. |
| [Knight puzzle](https://venkatamanojk.github.io/RTL-Chess-Lab/#puzzle) | Capture three pawns by clocking a knight position register. |

**[Open the homepage](https://venkatamanojk.github.io/RTL-Chess-Lab/)** · [Alternate public site](https://rtl-chess-lab.weedymeringue64.chatgpt.site/)

## How the hardware works

The chess game uses chess.js for full-game rules. The SystemVerilog teaching design checks one knight request at a time. A legal jump needs an L shape and a destination free of friendly pieces. At the rising edge, the register stores the destination for an accepted move or the source for a rejection.

```systemverilog
assign allow = shape_ok && !own_piece;
```

[knight_step.sv](knight_step.sv) implements the circuit. [tb_verify.sv](tb_verify.sv) independently predicts a legal jump using squared distance, checks permission and position with immediate assertions, and counts six input combinations.

### Run the starter testbench locally

With Icarus Verilog 12 installed, run these commands in the repository folder.

```sh
iverilog -g2012 -s tb_verify -o verify knight_step.sv tb_verify.sv
vvp verify
```

Expect `SUMMARY 6 0` for six requests with zero failures. The starter suite exercises four of six coverage bins. Choose **Coverage → Fill gaps** in the verification lab to exercise the other two.

## Source and tools

- [index.html](index.html) is the self-contained GitHub Pages build. For editable JavaScript, styles, tests and HDL, open **RTL files and waveforms → Download complete source** in the lab. In the extracted folder use `npm ci`, `npm test` and `npm run build` with Node.js 22 or newer and Python 3.
- Icarus Verilog runs locally through WebAssembly. The verification lab uses seeded JavaScript stimulus generation and SystemVerilog coverage counters. Concurrent SVA, covergroups and UVM are explained through examples. A full UVM simulator is outside this browser lab.
- The progress tracker saves course work in the current browser for each site separately.

[Project license](LICENSE) · Third-party software retains its own licenses. See **RTL files and waveforms → Credits & library licenses** for notices and source information.
