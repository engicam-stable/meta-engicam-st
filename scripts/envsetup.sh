#!/bin/bash -

_ENG_ROOTOE=$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)

cd "${_ENG_ROOTOE}"
META_LAYER_ROOT=layers
source layers/meta-st/scripts/envsetup.sh "$@" || { unset META_LAYER_ROOT _ENG_ROOTOE; return 1; }
unset META_LAYER_ROOT

# Additional layers needed by meta-engicam-st: <path>|<repository>|<branch>
for l in \
    "layers/meta-st/meta-st-stm32mp-tsn-swch|https://github.com/STMicroelectronics/meta-st-stm32mp-tsn-swch.git|wrynose" \
    "layers/meta-summit-radio/meta-summit-radio|https://github.com/Ezurio/meta-summit-radio.git|lrd-14.56.0.x"
do
    IFS='|' read -r path repo branch <<< "$l"
    if [ ! -f "${_ENG_ROOTOE}/${path}/conf/layer.conf" ]; then
        echo "[ERROR] Missing layer ${path}. Please clone it and source this script again:"
        echo "        git clone ${repo} -b ${branch} $(realpath -m --relative-to="${PWD}" "${_ENG_ROOTOE}/${path%/meta-summit-radio}")"
    elif ! grep -q "${path}[ \"']" conf/bblayers.conf; then
        echo "BBLAYERS += \"\${OEROOT}/${path}\"" >> conf/bblayers.conf
    fi
done

unset _ENG_ROOTOE l path repo branch
