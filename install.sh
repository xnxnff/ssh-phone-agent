#!/data/data/com.termux/files/usr/bin/bash

set -e

echo "🔹 SSH Phone Agent Installer"

# تحديث وتركيب متطلبات
pkg update -y
pkg install -y openssh tmux

# أخذ معلومات السيرفر
read -p "📡 Server IP: " SERVER_IP
read -p "🔌 Server Port (مثال 2222): " SERVER_PORT
read -p "👤 Username: " SERVER_USER

# إنشاء مجلد العمل
AGENT_DIR=$HOME/.ssh-agent
mkdir -p $AGENT_DIR

# إنشاء سكربت التشغيل
cat > $AGENT_DIR/start.sh << EOF
#!/data/data/com.termux/files/usr/bin/bash
tmux new-session -d -s ssh-agent \\
"ssh -o ServerAliveInterval=60 -p $SERVER_PORT $SERVER_USER@$SERVER_IP"
EOF

# سكربت الإيقاف
cat > $AGENT_DIR/stop.sh << EOF
#!/data/data/com.termux/files/usr/bin/bash
tmux kill-session -t ssh-agent 2>/dev/null
EOF

# سكربت الحالة
cat > $AGENT_DIR/status.sh << EOF
#!/data/data/com.termux/files/usr/bin/bash
tmux has-session -t ssh-agent 2>/dev/null && echo "🟢 SSH RUNNING" || echo "🔴 STOPPED"
EOF

chmod +x $AGENT_DIR/*.sh

# تشغيل مباشر
$AGENT_DIR/start.sh

echo ""
echo "✅ تم التثبيت بنجاح"
echo "📂 الأوامر:"
echo "تشغيل  : ~/.ssh-agent/start.sh"
echo "إيقاف  : ~/.ssh-agent/stop.sh"
echo "حالة   : ~/.ssh-agent/status.sh"
echo "🔒 الاتصال شغال بالخلفية 24/7"
