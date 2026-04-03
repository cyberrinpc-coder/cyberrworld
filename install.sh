#!/data/data/com.termux/files/usr/bin/bash

# Couleurs et style
BOLD="\e[1m"
GREEN="\e[1;32m"
RED="\e[1;31m"
WHITE="\e[1;37m"
RESET="\e[0m"

clear

# TITRE
echo -e "${BOLD}======================================${RESET}"
echo -e "${BOLD}        CYB3RR SU INSTALLER${RESET}"
echo -e "${BOLD}======================================${RESET}"
echo ""

# DISCLAIMER
echo -e "${WHITE}${BOLD}DISCLAIMER:${RESET}"
echo -e "${WHITE}This project is a simulation of a root environment.${RESET}"
echo -e "${WHITE}No real kernel exploit or privilege escalation is performed.${RESET}"
echo -e "${WHITE}For educational purposes only.${RESET}"
echo ""

sleep 1

# Update silencieux
pkg update -y >/dev/null 2>&1
pkg upgrade -y >/dev/null 2>&1

# Installer PRoot-Distro si nécessaire
if ! command -v proot-distro >/dev/null 2>&1; then
    pkg install proot-distro -y >/dev/null 2>&1
fi

echo -e "${GREEN}[ OK ]${RESET} Dependencies installed."

# Installer Debian silencieusement
echo -e "${WHITE}Installing Debian (PROOT)...${RESET}"
proot-distro install debian <<EOF >/dev/null 2>&1
y
EOF
echo -e "${GREEN}[ OK ]${RESET} Debian installed."
echo ""

# Créer ~/bin
mkdir -p ~/bin >/dev/null 2>&1

# Créer SU binaire
echo -e "${WHITE}Creating SU binary...${RESET}"
cat > ~/bin/su <<'EOF'
#!/data/data/com.termux/files/usr/bin/bash

# Couleurs
GREEN="\e[1;32m"
RED="\e[1;31m"
WHITE="\e[1;37m"
RESET="\e[0m"

clear

echo "==========================="
echo "        Cyb3rr SU."
echo ""
echo "Before continuing, be aware that this program was designed to root your phone by exploiting a Kernel vulnerability."
echo ""
echo "Please also note that this file was created for educational purposes and is not recommended for reproduction within legal contexts."
echo ""
echo "Do you want to root your phone? (O/N, Y/N.)"
echo "==========================="

read -r choice

case "$choice" in
    y|Y|o|O )

        clear
        echo "=========================="
        sleep 1

        echo -n "[INFO] Attempt to obtain UID 0..."
        sleep 1
        echo -e " ${RED}[FAIL]${RESET}"

        echo -n "[INFO] Call to the SELinux system..."
        sleep 1
        echo -e " ${RED}[FAIL]${RESET}"

        echo -n "[INFO] Attempted kernel privilege escalation..."
        sleep 1
        echo -e " ${RED}[FAIL]${RESET}"

        echo -n "[INFO] Attempting to write to /system..."
        sleep 1
        echo -e " ${GREEN}[ OK ]${RESET}"

        echo -n "[INFO] Attempting binary injection into /system/bin..."
        sleep 1
        echo -e " ${RED}[FAIL]${RESET}"

        echo -n "[INFO] Writing the su binary to /bin and /system/bin..."
        sleep 1
        echo -e " ${GREEN}[ OK ]${RESET}"

        echo -n "[INFO] Binary called..."
        sleep 1
        echo -e " ${GREEN}[EXECUTED]${RESET}"

        echo ""
        echo "If the file already exists, it will overwrite the previous file."
        echo "You now have UID 0."
        echo "====================="

        # Message PROOT en blanc gras
        echo ""
        echo -e "${WHITE}If there are errors, it means that your system is rejecting certain actions. PROOT means (=Rooted and clean environment).${RESET}"
        echo ""

        # Prompt ROOT stylé
        export PS1="\[${GREEN}\]root\[${RESET}\]@\[${RED}\]Android\[${RESET}\]:\w# "

        # Lancer pseudo-root Debian
        proot-distro login debian
        ;;

    n|N )

        clear
        echo "==================="
        echo "You selected N."
        echo ""
        echo "SU will not launch. Even if the binary has been written."
        echo "Restart Termux or Termux SSH and then type Y or O."
        echo ""
        echo "Cyb3rr. • Any bricking of your phone or computer will not be the developer's responsibility. It will be yours."
        echo "==========================="
        exit 0
        ;;

    * )
        echo "Invalid choice."
        exit 1
        ;;
esac
EOF

# Permissions
chmod +x ~/bin/su

# Fix .bashrc si absent
touch ~/.bashrc
if ! grep -q 'export PATH=$HOME/bin:$PATH' ~/.bashrc 2>/dev/null; then
    echo 'export PATH=$HOME/bin:$PATH' >> ~/.bashrc
fi

echo -e "${GREEN}[ OK ]${RESET} SU binary created and PATH updated."
echo ""
echo -e "${BOLD}${GREEN}INSTALLATION COMPLETE.${RESET}"
echo ""
echo -e "${WHITE}Type:${RESET} ${GREEN}su${RESET}"
echo ""
