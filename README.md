# Homebrew tap for InferMesh

[InferMesh](https://github.com/will-bates11/infermesh) is a peer-to-peer mesh
that routes LLM requests across your machines behind one OpenAI-compatible API.

```bash
brew install will-bates11/infermesh/infermesh
```

Upgrade with `brew upgrade infermesh`. A binary installed this way does not
update itself: `infermesh self-update` refuses and points back here.

The formula installs the prebuilt binary from the matching GitHub release:
macOS on Apple silicon and Intel, and Linux on x86_64.
