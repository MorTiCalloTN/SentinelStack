# SentinelStack

An open-source SOC platform built on SOCFortress CoPilot, as my final-year project at IRS Technologie (FS Sfax).

> Documentation and demo only. The original deployment files are no longer available.

## Demo
VIDEO_HERE

## Architecture
![Architecture and workflow](docs/architecture.png)

- **Detection:** Wazuh
- **Log aggregation:** Graylog and OpenSearch
- **Incident management:** SOCFortress CoPilot
- **Supporting services:** VirusTotal, Velociraptor, InfluxDB, Telegraf, Grafana, MinIO

## Tested attacks
| Attack | Tool | Rules | Response |
|---|---|---|---|
| SSH brute force | Hydra | 5760, 100100 | Active Response blocks the IP |
| SYN flood | hping3 | 100300 | iptables rate limiting |
| Phishing / malware | msfvenom | Wazuh File Integrity Monitoring | Verified with VirusTotal |
| SQL injection (DVWA) | sqlmap | 31103, 31152, custom 100200 | Alerting and analyst follow-up |

## Files
- [Custom Wazuh rules](detections/local_rules.xml)
- [iptables commands](detections/iptables.sh)
- [Full report](docs/report.pdf)

## Credits
[SOCFortress CoPilot](https://github.com/socfortress/CoPilot), Wazuh, Graylog, OpenSearch, Velociraptor and Grafana.
