set -euo pipefail

# refuse to run unless every variable it uses is set and non-empty.
: "${HOME_LAB_CONNECT:?HOME_LAB_CONNECT is not set or empty - aborting deploy}"
: "${OMNIUM_DEPLOY_LOCATION:?OMNIUM_DEPLOY_LOCATION is not set or empty - aborting deploy}"

bundle exec jekyll build
echo "BUILD DONE - RSYNC"
rsync -rv --delete _site/ "${HOME_LAB_CONNECT}:${OMNIUM_DEPLOY_LOCATION}"
