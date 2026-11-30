# jimmy

Interactive chat CLI for [ChatJimmy.ai](https://chatjimmy.ai), built on top of the
workflow-friendly [jimmy.sh](https://github.com/benoitpetit/jimmy) by Benoit Petit (MIT).

Works on any Linux (also macOS for the bash parts).

## Features

- **Ongoing chat** — type `jimmy` and chat back and forth with full conversation memory
- **Easy exit** — type `quit` or `exit`, or press Ctrl+C / Ctrl+D
- **Scriptable** — all the original one-shot flags still work (`--chat`, `--output`, `--file`, ...)
- **Zero heavy dependencies** — just `python3` (and `curl` for one-shot mode); no pip installs

## Install

```bash
git clone https://github.com/jddchatham/jimmy.git
cd jimmy
./install.sh
```

Or without cloning:

```bash
mkdir -p ~/.local/bin
curl -fsSL -o ~/.local/bin/jimmy     https://raw.githubusercontent.com/jddchatham/jimmy/main/jimmy
curl -fsSL -o ~/.local/bin/jimmy-cli https://raw.githubusercontent.com/jddchatham/jimmy/main/jimmy-cli
chmod +x ~/.local/bin/jimmy ~/.local/bin/jimmy-cli
```

- As a regular user it installs to `~/.local/bin`; with `sudo` it installs to `/usr/local/bin`.
- Override with `PREFIX=/some/dir ./install.sh`.
- If the install dir isn't on your `PATH`, the installer prints the exact line to add to your shell rc file.

Requirements: `python3` (>= 3.6), plus `curl` for one-shot mode. `jq` is optional (pretty-printing).

Uninstall: `./install.sh --uninstall`

## Usage

Interactive chat:

```text
$ jimmy
jimmy — ChatJimmy.ai (llama3.1-8B) — type 'quit' or 'exit' to leave, Ctrl+C to quit
you> My name is Zephyr and I like octopuses.
jimmy> Nice to meet you, Zephyr! ...
you> What is my name?
jimmy> Your name is Zephyr!
you> quit
```

One-shot mode (scripting, pipes, CI):

```bash
jimmy --quiet --chat "Capital of France?" | jq -r '.response'
jimmy --quiet --output raw --chat "Tell me a joke"
jimmy --quiet --file report.txt --chat "Summarize this document"
jimmy --list-models
jimmy --help
```

Environment overrides for interactive mode:

| Variable      | Default       | Meaning              |
|---------------|---------------|----------------------|
| `JIMMY_MODEL` | `llama3.1-8B` | model to chat with   |
| `JIMMY_TOPK`  | `8`           | top-K sampling value |

## How it works

`jimmy` (the interactive wrapper) keeps the conversation history in memory and POSTs the
full message list to `https://chatjimmy.ai/api/chat` each turn, then strips the stats
block from the reply. With any arguments it simply delegates to `jimmy-cli`, the original
one-shot script. Conversation history is **not** persisted between sessions.

## Disclaimer

By messaging Jimmy, you agree to the [ChatJimmy.ai](https://chatjimmy.ai) Terms and
Conditions and acknowledge you have read their Privacy Policy.

## Credits & License

- `jimmy-cli` (originally `jimmy.sh`) is by [Benoit Petit](https://github.com/benoitpetit),
  MIT licensed — see [LICENSE](LICENSE).
- Interactive wrapper and packaging by [jddchatham](https://github.com/jddchatham), MIT.
