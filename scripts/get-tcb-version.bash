#!/usr/bin/env bash
set -e

echo "= Obtaining version from child shell (via function):"
if tcb_version=$(torizoncore-builder --version); then
    echo "TorizonCore Builder version string: \"${tcb_version}\""
else
    echo "TorizonCore Builder version could not be determined."
    exit 1
fi

echo "= Obtaining version from child shell (via eval):"
if tcb_version=$(eval "${TCB_COMMAND}" --version); then
    echo "TorizonCore Builder version string: \"${tcb_version}\""
else
    echo "TorizonCore Builder version could not be determined via eval."
    exit 1
fi
