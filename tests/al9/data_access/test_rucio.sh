echo "Asking rucio about locations of a file, should see 2"

which rucio

rucio replica list file fardet-vd:prodmarley_nue_es_flat_radiological_decay0_dunevd10kt_1x8x14_3view_30deg_20250217T033222Z_gen_004122_supernova_g4stage1_g4stage2_detsim_reco.root --pfns --protocols=root

echo "If you got nothing, add a -v after rucio and see what the error may be"
