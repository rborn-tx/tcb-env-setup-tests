#!/usr/bin/env sh
set -e

SOURCE_IMAGE_URL="${SOURCE_IMAGE_URL:-https://artifacts.toradex.com:443/artifactory/torizoncore-oe-prod-frankfurt/scarthgap-7.x.y/release/38/verdin-imx8mp/torizon/torizon-minimal/oedeploy/torizon-minimal-verdin-imx8mp-Tezi_7.6.1%2Bbuild.38.tar}"
SOURCE_IMAGE_TAR="${SOURCE_IMAGE_TAR:-torizon-minimal-verdin-imx8mp-Tezi_7.6.1+build.38.tar}"
TARGET_DIR=${1?Destination directory must be passed}

mkdir -p "${TARGET_DIR}"
wget -c -q \
     -o "${TARGET_DIR}/get-image.log" \
     -O "${TARGET_DIR}/${SOURCE_IMAGE_TAR}" \
     "${SOURCE_IMAGE_URL}"
