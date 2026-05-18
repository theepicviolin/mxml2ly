# nix develop
{ pkgs }:
pkgs.mkShell {
  packages = with pkgs; [
    (python3.withPackages (
      p: with p; [
        tkinter
      ]
    ))
  ];
  shellHook = ''
    echo 
    echo Entering musicxml 2 lilypond devshell...
    export PS1="\n(mxml2ly devshell) $PS1"
  '';
}
