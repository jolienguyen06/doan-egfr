load protein/receptor_clean.pdb, prot
load protein/ligand_ref.pdb, xtal
load docking/redock/pmk_1.pdb, dock
hide everything
show cartoon, prot
color grey80, prot
show sticks, xtal
color yellow, xtal
show sticks, dock
color cyan, dock
hide sticks, hydro
set cartoon_transparency, 0.6
orient xtal
zoom xtal, 4
bg_color white
png results/redock_overlay.png, width=1600, height=1200, dpi=300, ray=1
