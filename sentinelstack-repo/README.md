# SentinelStack

An open-source SOC platform built on SOCFortress CoPilot, as my End-Of-Studies project at IRS Technologie (FS Sfax).

> Documentation and demo only. The original deployment files are no longer available.

## Demo


https://github.com/user-attachments/assets/cde68593-5466-4aaa-b11c-ac2f3a1a0d3d



## Architecture
![Architecture and workflow](docs/architecture.png)

- **Detection:** Wazuh
- **Log aggregation:** Graylog and OpenSearch
- **Incident management:** SOCFortress CoPilot
- **Supporting services:** VirusTotal, Velociraptor, InfluxDB, Telegraf, Grafana, MinIO


## Detection pipeline
![Detection pipeline](docs/detection-pipeline.png)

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
- [Full report](docs/report.pdf) Full report is available on Request !

## Credits
This project integrates these tools, which belong to their respective owners:

- [SOCFortress CoPilot](https://github.com/socfortress/CoPilot): incident management
- [Wazuh](https://wazuh.com): detection and response
- [Graylog](https://graylog.org) and [OpenSearch](https://opensearch.org): log processing and storage
- [Velociraptor](https://docs.velociraptor.app): endpoint forensics
- [VirusTotal](https://www.virustotal.com): threat intelligence
- [InfluxDB and Telegraf](https://www.influxdata.com), [Grafana](https://grafana.com): monitoring and dashboards
- [MinIO](https://min.io): artifact storage

Attack testing used Hydra, hping3, Metasploit (msfvenom), sqlmap and DVWA.
