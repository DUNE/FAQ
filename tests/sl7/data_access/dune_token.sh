echo "likely you should use ../tokentainer.sh to get a token and then launch the container"

htgettoken -i dune --vaultserver htvaultprod.fnal.gov -r interactive #:8200
export BEARER_TOKEN_FILE=/run/user/`id -u`/bt_u`id -u`
export X509_CERT_DIR=/cvmfs/oasis.opensciencegrid.org/mis/certificates
