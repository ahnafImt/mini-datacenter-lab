# Mini Data Center Server Lab

## Goal
Practice server maintenance, monitoring and attack response.

## Tools
VirtualBox, Ubuntu Server 24.04, mdadm (RAID 1), Bash, cron, UFW, Fail2ban

## Setup
Windows PC -> VirtualBox -> dc-lab (Ubuntu) -> OS disk + 2 mirrored disks

## What I did
- Built a RAID 1 array, failed a drive and replaced it
- Scheduled a health check every 5 minutes
- Blocked repeated failed SSH logins with Fail2ban

## Results
The data survived the drive failure, and the test attacker was banned
after 3 failed logins.

## What I learned
I learned how a RAID 1 mirror keeps data available when one drive fails,
and how to confirm a repair before closing a ticket. I also learned to
check logs to verify that a security control actually worked.
