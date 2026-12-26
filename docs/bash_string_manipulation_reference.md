# Bash String Manipulation Reference

A practical quick-reference guide for working with strings in Bash using built-in parameter expansion, comparisons, and character-by-character loops.

---

## 1. Basic Information & Slicing

| Operation | Syntax | Example (`s="Hello World"`) | Result |
| :--- | :--- | :--- | :--- |
| String length | `${#s}` | `${#s}` | `11` |
| Substring from index | `${s:start}` | `${s:6}` | `World` |
| Substring with length | `${s:start:len}` | `${s:0:5}` | `Hello` |
| From the end (negative) | `${s: -len}` | `${s: -5}` | `World` |

> **Note:** When using a negative offset, include a space after the colon (`${s: -5}`) so Bash does not confuse it with default-value syntax (`${s:-default}`).

---

## 2. Search & Replace

| Operation | Syntax | Example (`s="foo bar foo"`) | Result |
| :--- | :--- | :--- | :--- |
| Replace first match | `${s/old/new}` | `${s/foo/baz}` | `baz bar foo` |
| Replace all matches | `${s//old/new}` | `${s//foo/baz}` | `baz bar baz` |
| Replace at start only | `${s/#old/new}` | `${s/#foo/baz}` | `baz bar foo` |
| Replace at end only | `${s/%old/new}` | `${s/%foo/baz}` | `foo bar baz` |
| Delete first match | `${s/old}` | `${s/foo }` | `bar foo` |
| Delete all matches | `${s//old}` | `${s//foo}` | ` bar ` |

---

## 3. Trimming Prefixes & Suffixes

Useful for file paths, extensions, and delimiters. Let `p="/home/user/report.tar.gz"`.

| Operation | Syntax | Example | Result |
| :--- | :--- | :--- | :--- |
| Remove shortest prefix | `${p#pat}` | `${p#*/}` | `home/user/report.tar.gz` |
| Remove longest prefix | `${p##pat}` | `${p##*/}` | `report.tar.gz` |
| Remove shortest suffix | `${p%pat}` | `${p%.*}` | `/home/user/report.tar` |
| Remove longest suffix | `${p%%pat}` | `${p%%.*}` | `/home/user/report` |

**Mnemonic:** `#` strips from the **left** (prefix); `%` strips from the **right** (suffix). Doubling the symbol makes it **greedy** (longest match).

---

## 4. Case Conversion (Bash 4.0+)

Let `s="hello World"`.

| Operation | Syntax | Result |
| :--- | :--- | :--- |
| Capitalize first character | `${s^}` | `Hello World` |
| Uppercase all characters | `${s^^}` | `HELLO WORLD` |
| Lowercase first character | `${s,}` | `hello World` |
| Lowercase all characters | `${s,,}` | `hello world` |
| Toggle case (single char) | `[[ "$ch" =~ [a-z] ]] && ch="${ch^}" || ch="${ch,}"` | flips `a` ↔ `A` |

---

## 5. Default Values & Null Checks

| Syntax | Meaning |
| :--- | :--- |
| `${s:-default}` | Use `default` if `s` is unset or empty |
| `${s:=default}` | Assign and use `default` if `s` is unset or empty |
| `${s:+alt}` | Use `alt` if `s` is set and non-empty |
| `${s:?error}` | Exit with `error` message if `s` is unset or empty |

---

## 6. Conditionals & Pattern Matching

Always double-quote variables in `[ ... ]` and on the right-hand side of `=` when matching literally.

```bash
# Empty / non-empty
if [[ -z "$s" ]]; then echo "empty"; fi
if [[ -n "$s" ]]; then echo "not empty"; fi

# Exact equality
if [[ "$a" == "$b" ]]; then echo "equal"; fi

# Glob pattern match (unquoted right-hand side)
if [[ "$file" == *.sh ]]; then echo "shell script"; fi

# Regex match (unquoted right-hand side)
if [[ "$num" =~ ^[0-9]+$ ]]; then echo "digits only"; fi
```

---

## 7. Character-by-Character Looping

Use a C-style `for` loop with `${str:i:1}` when you need custom logic per character (reversing, counting, filtering).

```bash
#!/usr/bin/env bash

read -r -p "Enter a string: " str

length=${#str}
reversed=""
vowels=0
cleaned=""

for ((i = 0; i < length; i++)); do
  ch="${str:i:1}"

  # Reverse by prepending
  reversed="${ch}${reversed}"

  # Count ASCII vowels
  case "$ch" in
    [aAeEiIoOuU]) ((vowels++)) ;;
  esac

  # Keep alphanumeric chars and toggle letter case
  if [[ "$ch" =~ [a-z] ]]; then
    cleaned+="${ch^}"
  elif [[ "$ch" =~ [A-Z] ]]; then
    cleaned+="${ch,}"
  elif [[ "$ch" =~ [0-9] ]]; then
    cleaned+="$ch"
  fi
done

echo "Length:   $length"
echo "Reversed: $reversed"
echo "Vowels:   $vowels"
echo "Swapped:  $cleaned"
```

---

## 8. Splitting & Joining Strings

```bash
# Split by comma into an array
IFS=',' read -ra parts <<< "red,green,blue"
printf '%s\n' "${parts[@]}"

# Join array with a single-character delimiter
(IFS='-'; echo "${parts[*]}")   # Output: red-green-blue
```

---

## 9. Common Gotchas

* **Always quote expansions:** Write `"$s"` instead of `$s` to prevent word splitting and globbing on spaces or `*`.
* **Brace expansion doesn't expand variables:** Use `for ((i = 0; i < n; i++))` instead of `{0..$n}`.
* **Integer-only arithmetic:** Bash `((...))` only handles integers; use `awk` or `bc` for decimals.
* **Heavy text processing:** For large files or complex regex substitutions, prefer `awk` or `sed` over character-by-character Bash loops.