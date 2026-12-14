load data/raw/1M17.pdb, orig
create prot, orig and polymer and chain A
save protein/receptor_clean.pdb, prot
create lig, orig and resn AQ4
save protein/ligand_ref.pdb, lig
centerofmass lig
