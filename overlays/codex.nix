self: super:

{
  codex = super.codex.overrideAttrs (old: {
    version = "0.76.0";
    src = super.fetchFromGitHub {
      owner = "openai";
      repo = "codex";
      #tag = "rust-v0.76.0";
      tag = "rust-v0.76.0";
      hash = "sha256-sDL7gpq73RyyTgi97sxWDq6mhqQiYLyvSN76H8Pp3Uk=";
    };
  });
}

