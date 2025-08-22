# String Path

String Path are regular strings that act almost exactly like `Path`s and `PathBuf`s in Rust.

Many times I've wanted to create APIs that use path-like structures.
While using `PathBuf` works well for most filesystem related activities,
it can be overkill and sometimes costly to use them for OS agnostic tasks.

My need for something like String Path came when I was developing a tool for Minecraft.
The game uses namespaced ids formatted as such: `minecraft:block/dirt`.
This could be stored as a String for the namespace `minecraft` and `PathBuf` for `block/dirt`.
The issue, like many, is Windows. Since `PathBuf` is OS specific, there's a ton of Windows logic
that we don't need. It also allows for them to be formatted like `minecraft:block\dirt` which
could lead to undefined behaviour in our API (not the compiler kind).

`Path` is really just a wrapper around `OsStr`; same for `PathBuf` and `OsString`.
Converting between `PathBuf` and `String` is not as simple as it might seem and can even crash.

Why can't we just have strings with the exact same methods as paths,
but can be seamlessly converted between?
That's the goal for String Path; complete feature parity.

`SPath` is just a wrapper around `str`.

`SPathBuf` is just a wrapper around `String`.
