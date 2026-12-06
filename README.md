# README

How to use this system to turn obsidian vaults into books.

Run `make pdf` in a fresh checkout to build and open `example.pdf` from this README.

## Create book directory from obsidian vault

List your notes in `toc.txt` in reading order.

```sh
./obsidian-to-book -5 -i /path/to/vault < toc.txt
```

## Create book pdf from book directory

```sh
make pdf
```
