while true; do
  echo "------Network Scanning Options:------"
  echo "1) Scan open ports on the network" 
  echo "2) Scan service info on the network" 
  echo "3) Scan vulnerabilities on the network" 
  read -p "Please enter choice: " choice
case $choice in
  1)
    read -p "Enter target IP or Url (e.g. google.com): " target
    read -p "Enter network interface (e.g., eth0): " interface
    read -p "Enter port range (e.g. 1-65535): " port_range
    read -p "Enter spoofed ip (e.g., 12345): " spoofed_ip
    sudo nmap -p "$port_range" -S "$spoofed_ip" -T4 -e "$interface" -Pn "$target"
    ;;
  2)
    read -p "Enter target IP or Url (e.g. google.com):" target
    read -p "Do you want to use aggressive scan? (y/n): " aggressive
    if [ "$aggressive" = "y" ] || [ "$aggressive" = "Y" ]; then
      sudo nmap -sV -A -O --osscan-guess "$target"
    else
      sudo nmap -sV -A -O "$target"
    fi
    echo "Service info scan completed."
    ;;
  3)
    read -p "Enter target IP or Url ('e.g. google.com'): " target   
    read -p "Do you want use spoofed IP? (y/n): " use_spoofed_ip
    if [ "$use_spoofed_ip" = "y" ] || [ "$use_spoofed_ip" = "Y" ]; then
      read -p "Enter spoofed IP (e.g., 12345): " spoofed_ip
      read -p "Enter network interface (e.g., eth0): " interface
      echo "Using spoofed IP: $spoofed_ip"
      sudo nmap -O -sV -A -S "$spoofed_ip" -e $interface --script=vuln "$target"
    else
      echo "Scanning for vulnerabilities..."
      sudo nmap -O -sV -A --script=vuln "$target"
      echo "Scanning for vulnerabilities..."
    fi
    ;;
  *)
    echo "Invalid choice. Please try again."
    continue
    ;;
esac
done