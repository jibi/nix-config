self: super:

{
  dfu-programmer = super.dfu-programmer.overrideAttrs (old: {
    env = (old.env or {}) // {
      NIX_CFLAGS_COMPILE = "-std=gnu17";
    };
  });
}
