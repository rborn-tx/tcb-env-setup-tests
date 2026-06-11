#!/usr/bin/env zsh
set -e

echo "= Obtaining version from child shell (via function):"
if tcb_version=$(torizoncore-builder --version); then
    # This is not supposed to work.
    echo "TorizonCore Builder version string: \"${tcb_version}\""
    exit 1
else
    echo "TorizonCore Builder version could not be determined via function invocation (as expected)."
fi

echo "= Obtaining version from child shell (via eval):"
if tcb_version=$(eval "${TCB_COMMAND}" --version); then
    echo "TorizonCore Builder version string: \"${tcb_version}\""
else
    echo "TorizonCore Builder version could not be determined via eval."
    exit 1
fi
