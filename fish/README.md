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
