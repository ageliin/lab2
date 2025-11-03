#!/bin/bash
user=("Alina" "Karina" "Marina")

for name in "${user[@]}"
do
echo "Stvoreno: $name"
if [ -d "/home/$name" ]; then
echo "korustuvach $name isnue"
continue
fi

/usr/sbin/useradd -m -s /bin/bash "$name"
echo "korustuvach $name stvoreno"

password="${name}123"
echo "$name:$password" | /usr/sbin/chpasswd
echo "parol stvoreno: $password"

echo "ima korustuvacha: $name" > "${name}.txt"
echo "parol:$password" >> "${name}.txt"

mkdir -p /home/$name/.ssh
ssh-keygen -t rsa -b 2048 -f /home/$name/.ssh/id_rsa -N "" -q
cat /home/$name/.ssh/id_rsa.pub >> /home/$name/.ssh/authorized_keys
chown -R $name:$name /home/$name/.ssh

echo "SSH-stvoreno"
done
