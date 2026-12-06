<p align="center">
  <img src="assets/pet-dragon-logo-dark-chip.png" alt="Pet Dragon logo" width="160">
</p>

# Pet Dragon

> *The world's first original chess variant engine built natively in Rust*

**Created by Gokul Chandar**

**Developed with AI assistance**

**Licensed under GPL v3**

---

## Play Now

🎮 **[Play Pet Dragon in your browser](https://g-c-3.github.io/pet-dragon)**

No download required. Play against the Pet Dragon engine directly in
your browser — runs entirely client-side via WebAssembly.

---

## What is Pet Dragon?

Pet Dragon is an original chess variant where every game starts from any one of the unique 2,162,160 distinct legal opening positions. The King stays home — but everything else finds its own place.

Built in Rust as a standalone engine, purpose-built for Pet Dragon. It is
not a fork or port of any existing engine, but some search techniques and
the initial evaluation weights are adapted from Ethereal and Stockfish (both
GPL v3) — see [Acknowledgements](#acknowledgements).

---

## The Rules

### Starting Position

- The **White King always starts on e1** (its standard square)
- The remaining **15 White pieces** — 1 Queen, 2 Rooks, 2 Bishops,
  2 Knights, 8 Pawns — are placed **randomly across ranks 1 and 2**
- The two **Bishops must be on opposite coloured squares**
- **Black mirrors White exactly** — same file, opposite rank
  (rank 1 → rank 8, rank 2 → rank 7, same piece)
- The standard chess starting position is one valid Pet Dragon arrangement

### Pawns

- White pawns always move **toward rank 8**. Black toward **rank 1**.
  Direction never changes regardless of starting square.
- A pawn may **double-step on its very first move** from wherever it
  actually started:
  - White pawn on rank 1 → can jump to rank 3
  - White pawn on rank 2 → can jump to rank 4 (standard chess)
  - Same logic applies for Black from ranks 8 and 7
- **En passant** follows naturally from the double-step
- **Promotion** — White on rank 8, Black on rank 1

### Castling

Available **only** if the King and Rook happen to start on their
standard chess squares:

| Side | Kingside | Queenside |
|---|---|---|
| White | King e1 + Rook h1 | King e1 + Rook a1 |
| Black | King e8 + Rook h8 | King e8 + Rook a8 |

Since the King is always on e1/e8, castling depends entirely on
whether the randomly placed Rooks land on their standard squares.
All standard castling conditions apply.

### Everything Else

Identical to standard FIDE chess — checkmate, stalemate, draws,
promotion, en passant, insufficient material, threefold repetition,
fifty-move rule.

---

## The Engine

Pet Dragon is powered by a purpose-built Rust chess engine:

- **Pure Rust** — standalone codebase, not a fork of any engine
- **Bitboard representation** — industry-standard 64-bit board
- **Magic bitboards** — fastest known sliding piece attack generation
- **Alpha-beta search with PVS** — Principal Variation Search
- **Iterative deepening** — searches deeper within time limits
- **Lazy SMP** — multi-threaded parallel search
- **Handcrafted evaluation** — material, mobility, pawn structure,
  king safety, piece-square tables
- **Transposition table** — never evaluates the same position twice
- **UCI protocol** — works with any chess GUI
- **Skill Levels and strength limiting** — `Skill Level`, `UCI_LimitStrength`, `UCI_Elo`
- **Analysis tools** — MultiPV, pondering, Contempt
- **Play styles (experimental)** — `PlayStyle`: Balanced (default), Killer, Tactical, Positional, Endgame; no measured strength gain
- **Syzygy tablebases** — native builds, set `SyzygyPath`
- **WebAssembly** — runs natively in any modern browser
- **Handcrafted evaluation, Texel-tuned** — internal pinned-reference
  testing shows a ~39 Elo gain from Texel tuning alone over the
  starting Ethereal-derived weights; since Pet Dragon is a custom
  variant with no external rating pool, treat any absolute Elo figure
  as a relative internal comparison, not a calibrated FIDE-style rating
- **Experimental NNUE component** — implemented and trainable, currently
  disabled by default (0% blend weight) after A/B testing showed the
  current network doesn't yet outperform the handcrafted evaluation;
  the architecture is in place for future improvement

### Acknowledgements

Pet Dragon adapts ideas, techniques and starting parameters from other
open-source engines. Full details and license notices are in
[THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

- **Ethereal** (Andrew Grant, GPL v3) — initial evaluation weights
  (piece-square tables, mobility, king safety, pawns, open lines),
  later retuned for Pet Dragon with Texel tuning; pruning/LMR techniques
- **Stockfish** (Stockfish developers, GPL v3) — search techniques
  (late-move reductions, correction history) and king safety ideas
- **Reckless** — Rust engine architecture reference
- **Fathom / Pyrrhic** and **pyrrhic-rs** (MIT) — Syzygy tablebase probing

---

## Download

Desktop binaries are available on the
**[Releases page](https://github.com/g-c-3/pet-dragon/releases)**
for Windows, macOS (Apple Silicon and Intel), and Linux. Releases also
carry two WebAssembly packages: the browser game API and a UCI text
protocol build.

The engine speaks UCI — connect it to any chess GUI such as
Arena, BanksiaGUI, or CuteChess.

---

## Build from Source

```bash
# Native binary
cargo build --release

# WebAssembly: browser game API
wasm-pack build --target web --release -- --features wasm

# WebAssembly: UCI text protocol
wasm-pack build --target web --release -- --features uci-wasm
```

Requires Rust 1.75+ and wasm-pack for WASM builds.

---

## Project Status

**Core engine complete and fully tested.**

| Component | Status |
|---|---|
| Bitboard + magic bitboard move generation | ✅ Complete |
| Pet Dragon position generator (2,162,160 legal starts) | ✅ Complete |
| Search — alpha-beta, PVS, iterative deepening, Lazy SMP | ✅ Complete |
| Handcrafted evaluation — Texel-tuned | ✅ Complete |
| Transposition table (lock-free, age-based) | ✅ Complete |
| UCI protocol — pondering, MultiPV, Skill Levels, Contempt | ✅ Complete |
| Browser deployment — WebAssembly + GitHub Pages | ✅ Complete |
| NNUE evaluation | 🧪 Implemented, disabled by default (see above) |
| Syzygy tablebase support | ✅ Complete |

Extensive automated test suite — bitboards, move generation, search,
evaluation, UCI, and WASM — growing every session, run on every
commit via GitHub Actions.

---

## License

Pet Dragon is free software licensed under the
[GNU General Public License v3](LICENSE).

Copyright © 2026 Gokul Chandar. Licensed under GPL v3.

Portions are adapted from third-party GPL v3 and MIT-licensed projects;
see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

The Pet Dragon name and logo are not covered by the GPL license and may not
be used to imply endorsement of modified versions or derived products.

The web demo's `web/pit/` folder contains Stockfish.js 18 (Chess.com, GPLv3,
based on Stockfish) used only for comparison play. It is a separate work and
not part of Pet Dragon.

---

## Contributing

Pet Dragon is an open source project. Contributions, issues, and
discussions are welcome.

---

*Pet Dragon — an original chess variant by Gokul Chandar*

*Engine built in Rust from the ground up*

*Developed with AI assistance*
