#Contacts duckdns.org to keep your domain name pointing to your router, as it's public IP may change. Should be scheduled by cron by using crontab -e. More info in README.md

echo url="https://www.duckdns.org/update?domains=EXAMPLEDOMAIN&token=ENTERTOKENHERE&ip=" | curl -k -s -w " - $(date)\n" -K - > ~/VaultwardenRepo/duckdns/duck.log
