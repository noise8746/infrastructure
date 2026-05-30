#cloud-config

users:
  - name: ${admin_user}
    groups:
      - sudo
      - adm
      - systemd-journal
    sudo: "ALL=(ALL) NOPASSWD:ALL"
    shell: /bin/bash
    lock_passwd: false
    passwd: "${admin_password_hash}"
    ssh_authorized_keys:
      - "${admin_ssh_key}"

%{ if app_user != "" ~}
  - name: ${app_user}
    groups:
%{ for group in app_user_groups ~}
      - ${group}
%{ endfor ~}
    shell: /bin/bash
    lock_passwd: false
    passwd: "${app_password_hash}"
    ssh_authorized_keys:
      - "${app_user_ssh_key}"
%{ endif ~}

ssh_pwauth: true

chpasswd:
  expire: false

write_files:
  - path: /etc/ssh/sshd_config.d/99-cloud-init.conf
    content: |
      PasswordAuthentication yes
      PubkeyAuthentication yes
      PermitRootLogin no

package_update: true
package_upgrade: true

packages:
  - git
  - curl
  - htop

runcmd:
  - systemctl restart ssh || systemctl restart sshd
