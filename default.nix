{ pkgs }:
with pkgs;
rec {
  gsdjvu = callPackage ./gsdjvu {};
  ocrodjvu = callPackage ./ocrodjvu {};
  pdfalto = callPackage ./pdfalto {};
  pdftodjvu = callPackage ./pdftodjvu { gsdjvu = gsdjvu; pdfalto = pdfalto; };
  depress = callPackage ./depress {};
}
