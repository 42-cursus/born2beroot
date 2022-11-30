# Post install

Note:
- when `user` is being used, it refers to your username
- `pkg` refers to package(s)
## Setup sudo
1. Enter the super user: `su -`
2. Check for any update / upgrades (shouldn't be any): `apt update` & `apt upgrade`
3. Install the following packages `apt install openssh-server ufw libpam-pwquality`
	- SSH (`openssh-server`)
	- Uncomplicated firewall (`ufw`)
	- Password quality checker (`libpam-pwquality`)
4. Add yourself in the sudo group `usermod -aG sudo user`
	- `-a` add the user to the **group**(s). Use only with the **-G** option. 
	- `-G` list of groups to add to the user (separate groups with commas, not whitespaces)
5. Check the group has been set with `groups user` or `getent group sudo`
6. Open the sudoers file with `visudo`
7. Create this line right under the root version of it
   `user    ALL=(ALL:ALL) ALL`
8. You should now have access to `sudo`, try exiting the `su` with `exit` or `CTRL+D`
9. Try your sudo privileges with `sudo echo lol`
## Install SSH and setup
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
## Password setup
### Password quality check
You need the `libpam-pwquality` package
Enter the password quality config file `sudoedit /etc/pam.d/common-password`  and add the following at the end of the line `requisite  pam_pwquality.so`
1. `difok=7` number of character changes in the new password that differentiate it from the old password
2. `minlen=9` minimum acceptable size for the new password (plus one if credits are not disabled which is the default)
3. `dcredit=-1` credit for having at least one digits in the new password
4. `ucredit=-1` credit for having at least one upper case in the new password
5. `lcredit=-1` credit for having at least one lower case in the new password
6. `maxrepeat=3` reject passwords which contain more than 3 same consecutive characters
7. `reject_username` reject password if it contains the username in straight or reversed form
8. `enforce_for_root` apply those rules to root too
### Password expiration