# RTL Chess Lab

### [▶ Play Chess](https://venkatamanojk.github.io/RTL-Chess-Lab/#play)　·　[Digital arcade](https://venkatamanojk.github.io/RTL-Chess-Lab/#arcade)　·　[Clock lab](https://venkatamanojk.github.io/RTL-Chess-Lab/#timing)　·　[Learning dashboard](https://venkatamanojk.github.io/RTL-Chess-Lab/#roadmap)　·　[Open the verification lab](https://venkatamanojk.github.io/RTL-Chess-Lab/#verify)

Play a game with a friend on one device, then explore the digital logic behind a move. The lab runs in your browser. No installation or GitHub account is required.

[![Open the chessboard. RTL Chess Lab includes two-player chess, interactive circuits, a SystemVerilog editor and verification exercises.](chess-lab.jpg)](https://venkatamanojk.github.io/RTL-Chess-Lab/#play)

## New in Version 9 · [Digital arcade](https://venkatamanojk.github.io/RTL-Chess-Lab/#arcade)

Start here if you have never written code or played chess. The four games teach digital electronics through 20 short rounds.

| Game | Try this | What you learn |
| --- | --- | --- |
| [Binary rook](https://venkatamanojk.github.io/RTL-Chess-Lab/#arcade/rook/1) | Flip switches to reach the marked square. | Binary place value and six-bit addresses |
| [Gate match](https://venkatamanojk.github.io/RTL-Chess-Lab/#arcade/gates/1) | Match all four lamps in a truth table. | AND, OR, XOR and inversion |
| [Carry coins](https://venkatamanojk.github.io/RTL-Chess-Lab/#arcade/carry/1) | Trade two coins for one worth twice as much. | Binary addition and carry bits |
| [Shift train](https://venkatamanojk.github.io/RTL-Chess-Lab/#arcade/shift/1) | Send bits into a four-bit register. | Clock edges, shifting and storage |

Select **Check** to run the circuit with Icarus Verilog in your browser. Choose **Explain code** to learn the syntax, then **Save .sv** to keep a runnable example. Arcade stars are optional. The dashboard progress file carries them between devices and sites.

## [Clock lab](https://venkatamanojk.github.io/RTL-Chess-Lab/#timing)

Watch one knight move through two hardware registers. The browser runs a SystemVerilog testbench with Icarus Verilog and displays the resulting waveform.

1. Select **25 ns**. The knight is jumping from f3 to d4.
2. Choose **Active**, then **After NBA**. With `<=`, the current square becomes d4 and the previous square remembers f3.
3. Choose **Blocking**. Both registers now contain d4. The second statement read the value just written by the first.
4. Change the target on the board, then step through later edges to see what changed.

Use **Predict** for four practice questions or **Code & files** for the exact SystemVerilog, VCD waveform and event log. The VCD shows settled values. The in-block `$display` and `$strobe` reports distinguish Active and Postponed at the same timestamp. This example focuses on selected scheduling regions.

## Try it in one minute

1. Open **[Play Chess](https://venkatamanojk.github.io/RTL-Chess-Lab/#play)** and move the white knight from **g1** to **f3**.
2. Select **Signals**. The destination is `010101`. Counting from zero, rank 3 is 2 (`010`) and file f is 5 (`101`). Join the two groups to get the six-bit address.
3. Open **[Verify](https://venkatamanojk.github.io/RTL-Chess-Lab/#verify)** and choose **Ignore friendly pieces**. Test 02 shows why the knight must stay on g1 when its own pawn occupies e2.

## Run the lesson code

Start with [SystemVerilog basics](https://venkatamanojk.github.io/RTL-Chess-Lab/#basics). Predict the output, read the line-by-line explanation and run ten optional examples on wires, widths, signed numbers, clocked logic and more.

Try [lesson 3](https://venkatamanojk.github.io/RTL-Chess-Lab/#learn/3). Select **Run code** and then **Inject bug**. Swapping the rank and file bits still passes a1 and h8. The e4 test catches the error. Use **Restore code** to confirm the fix or **Save .sv** to keep the full testbench.

Icarus Verilog runs 27 lesson examples in the browser. Lessons 27–29 show the original concurrent assertion, constraint and covergroup alongside simplified runnable demos. The final scoreboard challenge now runs 9,728 checks, including unknown and high-impedance inputs.

## Follow the learning path

Start with [one square and one bit](https://venkatamanojk.github.io/RTL-Chess-Lab/#roadmap/1). The [dashboard](https://venkatamanojk.github.io/RTL-Chess-Lab/#roadmap) shows your next activity. You can also jump directly to a chapter.

| Chapter | New SystemVerilog challenge |
| --- | --- |
| [01 · Digital foundations](https://venkatamanojk.github.io/RTL-Chess-Lab/#roadmap/1) | Encode a square with six bits. |
| [02 · Combinational logic](https://venkatamanojk.github.io/RTL-Chess-Lab/#roadmap/2) | Detect a bishop diagonal and reject a zero-length move. |
| [03 · Clocked logic](https://venkatamanojk.github.io/RTL-Chess-Lab/#roadmap/3) | Count accepted moves on a rising clock edge. |
| [04 · Design structure](https://venkatamanojk.github.io/RTL-Chess-Lab/#roadmap/4) | Transfer a move using ready, valid and cancel. |
| [05 · Verification](https://venkatamanojk.github.io/RTL-Chess-Lab/#roadmap/5) | Flag wrong, unknown and undriven results in a scoreboard. |

The course has **48 activities** across 30 board lessons, five circuit assignments, five code challenges, three live debugging exercises and five skill checks. Each check requires three correct answers in one attempt. You can retry after reading the explanations.

Complete the path to download a personalized certificate as a PDF or PNG. This is a self-reported record of study with no external accreditation. Use **Dashboard → Progress file** to transfer completed activities between browsers or sites. Your name and code drafts stay out of the file.

<details>
<summary>Preview the learning dashboard</summary>

[![Chapter 2 includes jump logic, bishop movement and two debugging labs.](learning-path.jpg)](https://venkatamanojk.github.io/RTL-Chess-Lab/#roadmap/2)

</details>

## Choose a starting point

| Open | What you can do |
| --- | --- |
| [Play Chess](https://venkatamanojk.github.io/RTL-Chess-Lab/#play) | Play both sides on one board, inspect moves and export a PGN. |
| [Digital arcade](https://venkatamanojk.github.io/RTL-Chess-Lab/#arcade) | Learn binary, gates, arithmetic and registers in 20 playable rounds. |
| [SV basics](https://venkatamanojk.github.io/RTL-Chess-Lab/#basics) | Try ten short prediction exercises and run the code. |
| [Learn](https://venkatamanojk.github.io/RTL-Chess-Lab/#learn) | Work through 30 lessons, from a single bit to a verification scoreboard. |
| [Circuits](https://venkatamanojk.github.io/RTL-Chess-Lab/#circuits) | Explore gates, a multiplexer, a register, a decoder and a finite state machine. Complete five coding assignments. |
| [Clock lab](https://venkatamanojk.github.io/RTL-Chess-Lab/#timing) | Follow a connected knight sequence at six rising edges, compare assignment styles and inspect simulation phases. |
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
