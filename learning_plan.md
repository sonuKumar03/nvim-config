# Neovim Learning Plan: Zero to Fluent

**8 weeks · 1 hour a day · built around this config's keymaps**

You start from "still reaching for arrow keys and the mouse". By the end you'll edit with motions and
text objects, navigate projects and code without the file tree, and run multi-file refactors from the
keyboard.

Tick boxes as you go — open this file in Neovim, put the cursor on a `[ ]` and press `r` then `x`.
(That's already practice.)

---

## How to use the hour

| Time | What | Why |
| :--- | :--- | :--- |
| 10 min | **Warm-up drill** from the current week | Builds muscle memory, not knowledge |
| 40 min | **Real work in Neovim** — a small task from your actual project | Drills only stick when used for real |
| 10 min | **Review**: note what felt slow, look it up (`<leader>?`, `<leader>cm`, `<leader>cp`) | Turns friction into the next thing to learn |

**Rules that make this work**

1. **Use VS Code when you're under pressure.** Don't learn Vim on a deadline — you'll associate it with stress and quit.
2. **From week 2, install the VSCodeVim extension.** Your other hours in VS Code then become Vim motion practice too. This roughly triples your practice time for free. (Your `<leader>` maps won't exist there — only core motions transfer, and that's the point.)
3. **Learn one thing at a time.** Each week adds ~8–12 keys. Don't skip ahead; fluency with a few beats knowing many.
4. **When stuck:** `<leader>?` (which-key), `<C-p>` (command palette), `:help <thing>`, or the cheatsheets: `<leader>cm` (motions), `<leader>cp` (plugins).
5. **Expect to be slower for ~2–3 weeks.** That dip is normal. It ends.

---

## Week 1 — Survive: modes and basic movement

Goal: edit a file from start to finish without touching the mouse or arrow keys.

**Learn**
- Modes: `i` insert before cursor, `a` after, `o` new line below, `O` above, `<Esc>` back to normal
- Move: `h` `j` `k` `l`
- Save/quit: `:w`, `:q`, `:wq`, `:q!` (quit without saving)
- Undo/redo: `u`, `<C-r>`
- Delete: `x` (character), `dd` (line)
- Open files: `<leader>ff` (find file), `<leader>e` (file tree)

**Daily**
- [ ] Day 1: run `:Tutor` — do lessons 1.1–1.6
- [ ] Day 2: `:Tutor` lessons 2.x (deletion commands)
- [ ] Day 3: `:Tutor` lessons 3.x–4.x
- [ ] Day 4: real work — fix a small bug or write a test using only this week's keys
- [ ] Day 5: real work — same, and notice where you reached for the mouse
- [ ] Day 6–7: `:Tutor` lessons 5.x–7.x, then redo any lesson that felt shaky

**Checkpoint** — can you, without looking:
- [ ] open a file with `<leader>ff`, add a line, save, and quit
- [ ] undo three changes and redo one
- [ ] go a full 40-minute session without an arrow key

---

## Week 2 — Words, lines and the operator grammar

Goal: understand **verb + motion** — the idea that makes Vim worth it.

**Learn**
- Word motions: `w` next word, `b` back, `e` end of word (`W` `B` `E` treat `foo.bar()` as one word)
- Line motions: `0` start, `^` first non-blank, `$` end
- Find on line: `f<char>` jump to char, `t<char>` jump before it, `;` repeat, `,` repeat backwards
- Operators: `d` delete, `c` change (delete + insert), `y` yank (copy), `p` / `P` paste
- Combine: `dw`, `cw`, `d$` (= `D`), `c$` (= `C`), `yy`, `dt)`, `cf,`
- Counts: `3w`, `2dd`, `5j`
- **`.` repeats your last change** — the most underrated key in Vim

**Daily**
- [ ] Day 1: `:Tutor` → choose `vim-02-beginner` and work through it
- [ ] Day 2: install VSCodeVim in VS Code; use it for the rest of the day
- [ ] Day 3: drill — in a real file, rename 5 variables using `cw` + `.` on each occurrence
- [ ] Day 4: drill — on a long line, reach any character in ≤2 keystrokes using `f`/`t`/`;`
- [ ] Day 5–7: real work; every time you press `x` more than twice, replace it with a motion

**Checkpoint**
- [ ] change the text from the cursor to the next `(` in one command (`ct(`)
- [ ] delete 3 words with one command (`d3w`)
- [ ] explain why `cw` + `.` beats find-and-replace for 4 nearby edits

---

## Week 3 — Text objects, surround and visual mode

Goal: operate on *things* (a word, a string, a function) regardless of where the cursor is inside them.

**Learn**
- Text objects: `i` = inside, `a` = around (includes delimiters/space)
  - `ciw` change word, `daw` delete word + space
  - `ci"` `ci'` `ci(` `ci{` `ci[` `cit` (inside quotes / brackets / HTML tag)
  - `yi(` copy function arguments, `da{` delete a whole block
- **Treesitter objects (this config):** `vaf` / `vif` select a function / its body, `vac` / `vic` a class
  — try `daf`, `yif`, `cif`
- **Surround (nvim-surround):**
  - `ysiw"` wrap word in quotes, `yss)` wrap the line
  - `cs"'` change `"` to `'`, `ds(` delete surrounding parens
  - in visual mode: select, then `S"`
- Visual modes: `v` characters, `V` lines, `<C-v>` block; then any operator (`d`, `c`, `y`, `>`, `<`)
- Comments: `gcc` toggle line comment, `gc` + motion (`gcip` comments a paragraph), `gc` in visual

**Daily**
- [ ] Day 1: drill — in a JSON/TS file, change 10 string values using only `ci"`
- [ ] Day 2: drill — change 10 function arguments with `ci(`
- [ ] Day 3: drill — copy a function with `yaf`, paste it, rename it
- [ ] Day 4: drill — wrap/unwrap/change quotes and brackets with `ys` / `ds` / `cs`
- [ ] Day 5–7: real work; whenever you select with `v` + motions, ask "is there a text object for this?"

**Checkpoint**
- [ ] replace a function's entire body in one command (`cif`)
- [ ] turn `foo` into `"foo"` and then into `['foo']` without retyping `foo`
- [ ] comment out 5 lines with one command

---

## Week 4 — Moving through a file fast

Goal: get anywhere in the current file in a few keystrokes — no holding `j`.

**Learn**
- Big jumps: `gg` top, `G` bottom, `42G` line 42, `{` `}` paragraph/block, `%` matching bracket
- Screen: `<C-d>` / `<C-u>` half page, `H` `M` `L` top/middle/bottom of screen, `zz` center cursor line
- Relative numbers (already on): read the number in the gutter, then `7j` / `12k`
- Search: `/text` forward, `?text` back, `n` / `N` next/previous, `*` / `#` word under cursor
- **References (vim-illuminate):** `]r` / `[r` next/previous use of the symbol under the cursor
- Jumplist: `<C-o>` back to where you were, `<C-i>` forward (works now that `<Tab>` isn't remapped)
- Marks: `ma` set mark `a`, `'a` jump back to it; `` `. `` last change; `gi` resume insert where you left
- Breadcrumbs: `<leader>;` pick a symbol in the winbar (dropbar)

**Daily**
- [ ] Day 1: drill — in a 300+ line file, jump to 10 different spots using only relative counts
- [ ] Day 2: drill — navigate with `/` and `*` instead of scrolling
- [ ] Day 3: drill — use `%` to bounce between brackets, `{` `}` between functions
- [ ] Day 4: drill — set two marks in a file and bounce between them while editing
- [ ] Day 5–7: real work; banned: holding `j`/`k` for more than ~5 lines

**Checkpoint**
- [ ] go from top of file to the third usage of a variable in ≤4 keystrokes
- [ ] after jumping somewhere with `gd`, get back with `<C-o>`
- [ ] reach any visible line in one jump using the gutter numbers

---

## Week 5 — Moving through a project

Goal: stop using the file tree as your main navigation.

**Learn**
- **Telescope:** `<leader>ff` files, `<leader>fg` live grep, `<leader>fb` open buffers,
  `<leader>fh` help, `<leader>pf` frecent files, `<leader>pp` switch project
  - inside a picker: type to filter, `<C-n>` / `<C-p>` move, `<CR>` open, `<C-v>` open in vsplit, `<C-x>` in split
- Buffers: `]b` / `[b` next/previous, `<leader>bp` pick by letter, `<leader>bd` close
- Windows: `<C-w>v` vsplit, `<C-w>s` split, `<C-h>` `<C-j>` `<C-k>` `<C-l>` move (also across tmux panes),
  `<C-w>q` close, `<C-w>=` equalize
- File tree when you do need it: `<leader>e`, then `a` add, `d` delete, `r` rename, `m` move
- Sessions: `<leader>qs` restore this folder's session, `<leader>ql` restore the last one

**Daily**
- [ ] Day 1: drill — open 10 files by name with `<leader>ff` (type 3–4 letters, not full names)
- [ ] Day 2: drill — find 5 usages of a string across the project with `<leader>fg`
- [ ] Day 3: drill — work with 2 splits side by side (test + implementation)
- [ ] Day 4: drill — close Neovim mid-task, reopen, `<leader>qs`
- [ ] Day 5–7: real work; the file tree is only for creating/moving files

**Checkpoint**
- [ ] open any file in the project in under 3 seconds
- [ ] find where an error message string is defined without leaving Neovim
- [ ] jump between implementation and test in splits without the mouse

---

## Week 6 — Code navigation and the LSP

Goal: read and change code like an IDE user, but faster.

**Learn**
- Go to: `gd` definition, `gD` declaration, `gy` type definition, `gI` implementation
- References: `gr` (quickfix list, no node_modules) or `grr` (Telescope picker)
- Symbols: `gO` symbols in this file, `gW` across the workspace
- Info: `K` hover docs, `<leader>lk` signature help
- Change: `<leader>rn` rename (live preview), `<leader>ca` code action (auto-import, fix)
- Diagnostics: `]d` / `[d` next/previous (opens a float), `<leader>cd` line details
- **Trouble:** `<leader>xx` all diagnostics, `<leader>xX` this buffer, `<leader>xe` errors only,
  `<leader>xr` references panel, `<leader>xs` symbols outline
- Format: saving formats automatically; `<leader>cf` formats manually

**Daily**
- [ ] Day 1: drill — trace a feature from its entry point using only `gd` and `<C-o>`
- [ ] Day 2: drill — rename a symbol used in 3+ files with `<leader>rn`
- [ ] Day 3: drill — fix every diagnostic in a file using `]d` + `<leader>ca`
- [ ] Day 4: drill — understand an unfamiliar file using `gO` and `K` before reading it top to bottom
- [ ] Day 5–7: real work; do a full bug fix in Neovim, from finding it to committing

**Checkpoint**
- [ ] go to a definition in another file and come back in two keystrokes total
- [ ] add a missing import with `<leader>ca` instead of typing it
- [ ] list every error in the project in one keystroke

---

## Week 7 — Power editing: repeat, record, replace

Goal: make one change, then apply it 50 times.

**Learn**
- **Macros:** `qa` start recording into `a`, do the edit, `q` stop; `@a` replay, `@@` replay again, `10@a`
  - rule: start the macro at a predictable spot (`0` or `^`) and end by moving to the next target (`j`)
- **Registers:** `"ayy` yank into `a`, `"ap` paste from it; `"0p` last yank (survives deletes);
  `"+y` system clipboard (already the default here); `:reg` to see them all
- **Substitute:** `:s/old/new/` this line, `:%s/old/new/g` whole file, `:%s/old/new/gc` confirm each
  — the preview split (`inccommand`) shows results as you type
- **Global:** `:g/pattern/d` delete matching lines, `:g/TODO/normal A !` run normal commands on matches
- **Visual block:** `<C-v>`, select a column, `I` insert at all lines, `A` append, `c` change
- **Project-wide (Spectre):** `<leader>sr` search & replace (word under cursor), `<leader>sR` this file,
  `<leader>sw` selection, `<leader>sA` apply
- **Quickfix:** after `gr` or a grep, `]q` / `[q` next/previous item, `:cdo s/old/new/ | update` change all

**Daily**
- [ ] Day 1: drill — record a macro that turns 10 lines of `key: value` into `"key": "value",`
- [ ] Day 2: drill — use `<C-v>` + `I` to add a prefix to 15 lines
- [ ] Day 3: drill — `:%s` with a capture group: `:%s/\(\w\+\)Id/\1_id/g`
- [ ] Day 4: drill — rename a string across the project with Spectre, review, apply
- [ ] Day 5–7: real work; any edit you're about to repeat 3+ times → macro or `.`

**Checkpoint**
- [ ] record, run and fix a macro without starting over
- [ ] paste a yank after having deleted something in between (`"0p`)
- [ ] replace a string in 20 files and review every change first

---

## Week 8 — Git, terminal and making the editor yours

Goal: finish whole tasks without leaving Neovim — and start shaping your config.

**Learn**
- **Hunks (gitsigns):** `]h` / `[h` next/previous change, `<leader>gp` preview, `<leader>gs` stage hunk,
  `<leader>gr` reset hunk, `<leader>gb` toggle blame, `ih` hunk text object (`dih`, `vih`)
- **Diffs & history:** `<leader>gv` diff view, `<leader>gH` current file history, `<leader>gC` close
- **LazyGit:** `<leader>gg` (needs `brew install lazygit`)
- **Terminal:** `<C-\>` toggle; in the terminal, `<C-\><C-n>` returns to normal mode
- **Python practice:** `:LCP name` new scratch file, `:LCPR` run it
- **Make it yours:**
  - add one keymap of your own to `lua/config/keymaps.lua` for something you did by hand this week
  - run `~/.config/nvim/scripts/check.sh` afterwards to confirm nothing broke
  - read `:help user-manual` chapters 1–10 (skim what you already know)

**Daily**
- [ ] Day 1: drill — review your own diff hunk by hunk with `]h` + `<leader>gp`, stage some with `<leader>gs`
- [ ] Day 2: drill — find who changed a line and when (`<leader>gb`, `<leader>gH`)
- [ ] Day 3: drill — run tests in `<C-\>`, jump to a failure, fix it, rerun
- [ ] Day 4: add your first keymap; run `check.sh`
- [ ] Day 5–7: real work; one complete feature — code, test, review, commit — in Neovim only

**Checkpoint**
- [ ] stage part of a file, not all of it
- [ ] go from a failing test in the terminal to the broken line without the mouse
- [ ] explain one line of your config you didn't understand in week 1

---

## After week 8

- **Swap the default:** use Neovim for normal work and VS Code only when you need its debugger or a VS Code-only tool.
- **Go deeper, one topic a week:** `:help text-objects`, `:help registers`, `:help quickfix`, `:help :g`,
  `:help usr_12` (clever tricks), `:help lua-guide`.
- **Practice tools:** `:Tutor` again (you'll fly through it), [vim-be-good](https://github.com/ThePrimeagen/vim-be-good)
  for timed drills, [Vim Adventures](https://vim-adventures.com) for fun.
- **Watch for slow habits:** if you press the same key 4+ times in a row (`jjjj`, `xxxx`, `wwww`),
  there's a faster way — find it.
