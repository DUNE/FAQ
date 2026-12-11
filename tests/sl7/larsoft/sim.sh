EVENTS=2

lar -n $EVENTS -c prod_gamma_0.1-2.0GeV_isotropic_dune10kt_1x2x6.fcl  -o gen_$EVENTS.root >& gen_$EVENTS.log
if [ $? -ne 0 ]; then
    echo "lar gen step failed"
    exit 1
fi

lar -n $EVENTS -c supernova_g4_dune10kt_1x2x6.fcl -o g4_$EVENTS.root gen_$EVENTS.root >& g4_$EVENTS.log 

if  [ $? -ne 0 ]; then
    echo "lar g4 step failed"
    exit 1
fi

lar -n $EVENTS -c standard_detsim_dune10kt_1x2x6.fcl  -o detsim_$EVENTS.root g4_$EVENTS.root >& detsim_$EVENTS.log
if [ $? -ne 0 ]; then
    echo "lar detsim step failed"
    exit 1
fi

lar -n $EVENTS -c reco1_supernova_dune10kt_1x2x6.fcl  -o reco_$EVENTS.root detsim_$EVENTS.root >& reco_$EVENTS.log
if [ $? -ne 0 ]; then
    echo "lar reco step failed"
    exit 1
fi
