export RUCIO_ACCOUNT=justinreadonly
export METACAT_AUTH_SERVER_URL=https://metacat.fnal.gov:8143/auth/dune
export METACAT_SERVER_URL=https://metacat.fnal.gov:9443/dune_meta_prod/app

export DUNESW_VERSION=v10_31_00d00
export DUNESW_QUALIFIER=e26:prof
source /cvmfs/dune.opensciencegrid.org/products/dune/setup_dune.sh

export UPS_OVERRIDE="-H Linux64bit+3.10-2.17"
export DUNEDATA=/exp/dune/data/users/$USER
export SCRATCH=/pnfs/dune/scratch/users/$USER
export DUNEAPP=/exp/dune/app/users/$USER

setup -B dunesw ${DUNESW_VERSION} -q ${DUNESW_QUALIFIER}
setup -B dunereco ${DUNESW_VERSION} -q ${DUNESW_QUALIFIER}

#setup webevd v10_21_00 -q ${DUNESW_QUALIFIER}
setup metacat
setup rucio
setup justin
