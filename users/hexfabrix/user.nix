{
  username,
  ...
}:

{

  users.users.${username} = {
    isNormalUser = true;
    home = "/home/${username}";
    extraGroups = [
      "wheel"
    ];
  };

}
