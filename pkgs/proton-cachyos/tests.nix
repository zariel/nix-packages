{
  runCommand,
  proton-cachyos,
  proton-cachyos-x86_64-v3,
}:
runCommand "proton-cachyos-install-layout" { } ''
  test -f ${proton-cachyos.steamcompattool}/compatibilitytool.vdf
  test -x ${proton-cachyos.steamcompattool}/proton
  grep -F '"display_name" "Proton-CachyOS"' \
    ${proton-cachyos.steamcompattool}/compatibilitytool.vdf
  test -f ${proton-cachyos-x86_64-v3.steamcompattool}/compatibilitytool.vdf
  test -x ${proton-cachyos-x86_64-v3.steamcompattool}/proton
  grep -F '"display_name" "Proton-CachyOS (x86-64-v3)"' \
    ${proton-cachyos-x86_64-v3.steamcompattool}/compatibilitytool.vdf
  touch $out
''
