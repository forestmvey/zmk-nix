{ lib
, buildSplitKeyboard
, self
}:

buildSplitKeyboard {
  name = "corne-firmware";

  src = lib.sourceFilesBySuffices self [ ".board" ".cmake" ".conf" ".defconfig" ".dts" ".dtsi" ".json" ".keymap" ".overlay" ".shield" ".yml" "_defconfig" ];

  board = "nice_nano@2.0.0//zmk";
  shield = "corne_%PART%"; #TODO: add support for "nice_view_adapter nice_view";

  zephyrDepsHash = "sha256-Y+QtAFAsJ4KPFysMesykbqR6kb63uvWRmLeMC5ZkjKs=";

  meta = with lib; {
    description = "Keyboard firmware for Corned with oled screens";
    license = licenses.mit;
    platforms = platforms.all;
  };
}
