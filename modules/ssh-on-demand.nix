{ lib, ... }:

{
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  # 起動時には無効 (手動で on / off)
  systemd.services.sshd.wantedBy = lib.mkForce [ ];

  # クライアントの公開鍵
  users.users.quiet.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOykKWLqXJ38lvCXI/n4wTP2SaP1qTlvEjQgS/g8t5JQ server0ftherea1m@gmail.com"
  ];

  environment.shellAliases = {
    ssh-on = "sudo systemctl start sshd";
    ssh-off = "sudo systemctl stop sshd";
  };
}
