![Interface](./Image/image.png)

## EddyRecon 🔍

### Network Reconnaissance & Port Scanning Tool

EddyRecon is a Bash-based network reconnaissance tool powered by Nmap and Enum4Linux. It automates TCP port scanning, identifies open ports, detects running services and their versions, enumerate users, shares, password policy and saves scan results to a text file for further analysis.

Built for Ethical Hackers and Network Security engineers to automate host or network enumeration and reporting processes.

⸻

🚀 Features

* Port Range Scanning: Scan user-defined TCP port ranges.
* Open Port Detection: Identify open ports on a target host.
* Service Version Detection: Detect services and their reported versions using Nmap.
* Scan Results Export: Automatically save scan output to `scan_results.txt`.
* Target Input: Accept IP addresses and domain names.
* Terminal Interface: Custom EddyRecon ASCII branding and colored terminal output.
* Users, Shares and Password policies enumeration.
* Input Validation: Validate user-entered port ranges.

🛠️ Technologies Used

* Bash Shell Scripting
* Nmap
* Enum4linux
* Linux / Kali Linux

📋 Requirements

Before running EddyRecon, ensure you have:

* Linux operating system (Kali Linux recommended).
* Bash shell.
* Nmap installed.

Install Nmap:

```bash
sudo apt update
sudo apt install nmap -y
```

📥 Installation

Clone the repository:

```bash
git clone https://github.com/EdwinDev-I/EDDYRecon.git
```

Navigate into the project directory:

```bash
cd EDDYRecon
```

Grant execution permissions to it:

```bash
chmod +x eddyrecon.sh
```

▶️ Usage

Start EddyRecon:

```bash
./eddyrecon.sh
```

Enter your target IP address or domain name when prompted.

Example:

Enter target IP/domain: 192.168.1.10

Enter port range (e.g. 1-1000): 1-1000

EddyRecon will initiate the scan and identify open ports and their associated service versions.

📊 Example Scan Results

PORT     STATE SERVICE VERSION

22/tcp   open  ssh     OpenSSH

80/tcp   open  http    Apache httpd

443/tcp  open  https   Apache httpd

3306/tcp open  mysql   MySQL


Illustrative output only. Actual results depend on the target.

📁 Output

Scan results are automatically saved to:

[scan_results.txt](./scan_results.txt)

The file contains Nmap scan and Enum4liux information, including detected open ports, services, version, users, shares, and password policy details.

Note: Each new scan overwrites the previous results file.

---

### Project Structure 

```bash
EddyRecon/
├── Image/
|      └── image.png
├── eddyrecon.sh
├── README.md
├── LICENSE
└── scan_results.txt
```

---

### Developed By

[Ifeanyi Edwin Mgbolu](https://github.com/EdwinDev-I)

Technology Builder & Researcher

---

### 📜 License
EddyRecon is licensed under the:

[MIT License.](LICENSE)


---

## ⚠️ Disclaimer
>🔐 Responsible Usage
EddyRecon is intended for educational purposes, network troubleshooting, and authorized security assessments.
Only scan systems and networks that you own or have explicit permission to test.
The developer is not responsible for unauthorized or malicious use of this tool.

⸻


⭐ If you find EddyRecon useful, consider starring the repository and following the project for future updates.

EDDYRecon — Discover. Analyze. Secure.
