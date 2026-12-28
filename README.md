# Secret Scanner

Catches API keys, tokens and private keys before you commit them.

## Requirements

bash, GNU grep.

## Setup

```bash
chmod +x secret_scan.sh
```

## Usage

```bash
./secret_scan.sh ~/my-repo
```

## How it works

Matches common secret formats and prints only the file and line. Exit code 1 lets it block a pre-commit hook or CI job.

## Limitations

Pattern matching can miss secrets or raise false alarms. It does not scan Git history.

## Responsible use

Run this only on systems and files you own or have permission to check.
