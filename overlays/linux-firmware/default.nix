final: prev:
{
  linux-firmware = prev.linux-firmware.overrideAttrs (old: {
    postUnpack = ''
      echo "########################"
      echo "CHANGEING FILE"
      echo "########################"
      ls -la source
      cp ${./rtw8852c_fw-2.bin} source/rtw89/rtw8852c_fw-2.bin
      patchShebangs .
    '';
  });
}
