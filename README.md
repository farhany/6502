# 6502

An incomplete 6502 emulator written in Ruby. It currently handles a small set of instructions, so it cannot run the included BASIC image yet.

Requires Ruby. From the repository root, make and run a two-byte image using the implemented `LDX` instruction:

```sh
ruby -e 'File.binwrite("sample.img", [0xA2, 0x41].pack("C*"))'
ruby 6502.rb sample.img
```

Pass a binary image path as the first argument. Run the tests with:

```sh
ruby test_6502.rb
```
