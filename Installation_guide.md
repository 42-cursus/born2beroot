## Post install

Note:
- when `user` is being used, it refers to your username
- `pkg` refers to package(s)
### Setup sudo
1. Enter the super user: `su -`
2. Check for any update / upgrades (shouldn't be any): `apt update` & `apt upgrade`
3. Install the following packages `apt install openssh-server ufw libpam-pwquality`
	1. SSH (`openssh-server`)
	2. Uncomplicated firewall (`ufw`)
	3. Password quality checker (`libpam-pwquality`)
4. Add yourself in the sudo group `usermod -aG sudo user`
	- `-a` add the user to the **group**(s). Use only with the **-G** option. 
	- `-G` list of groups to add to the user (separate groups with commas, not whitespaces)
5. Check the group has been set with `groups user` or `getent group sudo`
6. Open the sudoers file with `visudo`
7. Copy this line and change root with your username `root    ALL=(ALL:ALL) ALL`
### Install SSH and setup
1. Go to `/etc/ssh/ssdh_config`
2. Change `#Port 22` to `Port 4242`
3. Enable ufw: `ufw enable`
4. Allow the port 4242 `ufw allow 4242`
5. Check it `ufw status (numbered)`
6. Restart ssh and check its status and port `service sshd restart` & `service sshd status`
7. Portforward 4242 on the VM:
	1. Open the VM settings
	2. Go to `Network`
	3. Click on `Advanced`
	4. Click on `Port Forwarding`
	5. Create a new rule
	6. Set the `Host Port` and `Guest Port` to `4242`
8. Try to connect on a terminal outside the VM with `ssh user@127.0.0.1 -p 4242`
### Password setup
