#export DATA=root://ccxrootdegee.in2p3.fr:1094/pnfs/in2p3.fr/data/dune/disk/hd-protodune/d1/a6/np04hd_raw_run029147_0032_dataflow4_datawriter_0_20240912T110618.hdf5
#export DATA=root://ccxrootdegee.in2p3.fr:1094/pnfs/in2p3.fr/data/dune/disk/hd-protodune/fe/15/np04hd_raw_run029147_0032_dataflow3_datawriter_0_20240912T110617.hdf5
#export DATA=root://fndca1.fnal.gov:1094//pnfs/fnal.gov/usr/dune/scratch/users/schellma/np04hd_raw_run029147_0032_dataflow3_datawriter_0_20240912T110617.hdf5
export DATA=/exp/dune/data/users/schellma/np04hd_raw_run029147_0032_dataflow3_datawriter_0_20240912T110617.hdf5  
LD_PRELOAD=$XROOTD_LIB/libXrdPosixPreload.so lar -c standard_reco_protodunehd_keepup.fcl $DATA -n 1 >& keepup.log
