final: prev: {
  yabai = prev.yabai.overrideAttrs (_: {
    version = "7.5.1";

    src = prev.fetchFromGitHub {
      owner = "Christian-SC26";
      repo = "yabai";
      rev = "v7.5.1";
      hash = "sha256-94MULH+UDwp0vtfSy/iTBMaCKQndc02yNBV2VboN45Q=";
    };
  });
}
