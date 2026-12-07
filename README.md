# facebook

Shared root namespace for Facebook documents. It declares `Facebook` and nothing else; a package named `facebook-x` extends it with `Facebook.X`.

## Laws

- `Facebook` is an uninhabited namespace. A package named `facebook-x` declares `Facebook.X` beneath it and depends on this package.
