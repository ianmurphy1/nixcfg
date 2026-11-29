final: prev: {
  linux-firmware = prev.linux-firmware.overrideAttrs (old: rec {
    version = "20261019";
    src = prev.fetchzip {
      url = "https://cdn.kernel.org/pub/linux/kernel/firmware/linux-firmware-${version}.tar.xz";
      hash = "";
    };
  });
}
