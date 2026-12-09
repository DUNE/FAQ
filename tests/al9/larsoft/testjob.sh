time lar -n 1 -c mcc12_gen_protoDune_beam_cosmics_p1GeV.fcl -o gen.root >& gen.log
time lar -n 1 -c protoDUNE_refactored_g4_stage1.fcl gen.root -o g4_stage1.root >& g4_stage1.log
time lar -n 1 -c protoDUNE_refactored_g4_stage2_sce_datadriven.fcl g4_stage1.root -o g4_stage2.root >& g4_stage2.log
time lar -n 1 -c protoDUNE_refactored_detsim_stage1.fcl g4_stage2.root -o detsim_stage1.root >& detsim_stage1.log
time lar -n 1 -c protoDUNE_refactored_detsim_stage2.fcl detsim_stage1.root -o detsim_stage2.root >& detsim_stage2.log 
time lar -n 1 -c protoDUNE_refactored_reco_35ms_sce_datadriven_stage1.fcl detsim_stage2.root -o reco_stage1.root >& reco_stage1.log
time lar -c eventdump.fcl reco_stage1.root >& eventdump_output.txt
time config_dumper -P reco_stage1.root >& config_output.txt
product_sizes_dumper -f 0 reco_stage1.root >& productsizes.txt
