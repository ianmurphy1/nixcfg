{ pkgs, ... }:
{
  # Collection of cli tools that didn't really fit
  # into a specific place
  environment.systemPackages = with pkgs; [
    libation ntfs3g usbutils
    openssl kubelogin-oidc csvkit
    vault-bin jq jp yq-go fastfetch 
    bat zip bottom zoxide
    unrar unzip sops age
    tree ripgrep fd
    terraform-ls cachix
    google-cloud-sdk
    texliveFull
    pgcli dig
    age-plugin-yubikey age
    inetutils
    randpass
    mirror ovhcloud-cli
    yubikey-manager
    ssh-ssm
    cloudflared
    miller
    parallel
    pinact
  ] ++ (with pkgs.unstable; [
    man-pages
  ]);

  services.pcscd.enable = true;
}
