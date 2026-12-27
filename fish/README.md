# Fish functions

## mkdirr

- this function creates a directory or directories exactly like `mkdir` command
- on successful directory creation it changes the current working directory to the newly created directory
- in case of creating more directories at once, it changes the current working directory to the last newly created directory

**Example:**

```fish
mkdirr somedir
# you can use options as well
mkdirr -p somedir/somechilddir
```

**Example with more arguments:**

```fish
mkdirr firstdir seconddir thirddir
# then cd's to the thirddir
```

## hex2rgb and rgb2hex

Fish functions for converting colors between hex and RGB(A).

### Copy the output to clipboard

Use the optional `-c` or `--copy` flag after the function name.
Tab completes the flag.

### hex2rgb

The `#` is optional. Quote the value if you include it.

```fish
hex2rgb '#121317'    # rgb(18, 19, 23)
hex2rgb 121317cc     # rgba(18, 19, 23, 0.8)
```

### rgb2hex

Accepts `rgb()`, `rgba()` or plain numbers, with or without spaces.
Color values range from 0 to 255, alpha from 0 to 1.

```fish
rgb2hex 'rgb(18, 19, 23)'       # #121317
rgb2hex 'rgba(18,19,23,0.8)'    # #121317cc
rgb2hex 18 19 23                # #121317
```

### Completion

Copy a color, type the command and a space, then press **Tab**.
A matching clipboard value is offered as a completion.
Requires `wl-clipboard`.

| Command   | Suggested clipboard value            |
| --------- | ------------------------------------ |
| `hex2rgb` | 6 or 8 hex digits, with optional `#` |
| `rgb2hex` | `rgb(...)` or `rgba(...)`            |

