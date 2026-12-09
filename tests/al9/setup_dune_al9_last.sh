# find a spack environment and set it up
# setup spack

# this is for spack v1.1
echo "setup-prototype.sh"
. /cvmfs/dune.opensciencegrid.org/spack/setup-env.sh
# go back to rucio v38
spack env activate dunesw-10_31_00d00-justin-01_06_05-prototype
echo "Activated dunesw-10_31_00d00-justin-01_06_05-prototype to get rucio v38"

echo "load GCC so don't use system"
echo "GCC"
spack load gcc@12.5.0 arch=linux-almalinux9-x86_64_v3

# set up some disk areas
export DUNEDATA=/exp/dune/data/users/$USER
export DUNEAPP=/exp/dune/app/users/$USER
export PERSISTENT=/pnfs/dune/persistent/users/$USER
export SCRATCH=/pnfs/dune/scratch/users/$USER
