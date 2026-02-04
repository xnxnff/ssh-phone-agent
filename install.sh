#!/data/data/com.termux/files/usr/bin/bash

echo "=== SSH Phone Agent Installer ==="
echo

# تحديث الحزم
pkg update -y
pkg install -y openssh git

echo
read -p "ادخل IP السيرفر: " SERVER_IP
read -p "ادخل بورت SSH [2222]: " SERVER_PORT
SERVER_PORT=${SERVER_PORT:-2222}

echo
echo "يتم إنشاء مفاتيح SSH..."
mkdir -p ~/.ssh
if [ ! -f ~/.ssh/id_ed25519 ]; then
  ssh-keygen -t ed25519 -N "" -f ~/.ssh/id_ed25519
fi

echo
echo "هذا هو المفتاح العام (انسخه للسيرفر):"
echo "--------------------------------"
cat ~/.ssh/id_ed25519.pub
echo "--------------------------------"

echo
echo "بعد إضافة المفتاح إلى السيرفر، شغّل الاتصال بهذا الأمر:"
echo
echo "ssh -p $SERVER_PORT user@$SERVER_IP"
echo
echo "تم."
