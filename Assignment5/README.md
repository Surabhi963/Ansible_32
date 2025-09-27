# 📘 Assignment-5 : Ansible Role for **Nginx**
---

## 🎯 **Objective**
Create an *Ansible Role* for the assigned tool (**Nginx**) with the following features:

- ✅ Install **version-specific** Nginx package.  
- ✅ Should be **OS independent** (Ubuntu / CentOS).  
- ✅ Configuration should be **parameterized using variables**.  
- ✅ Use a **Jinja2 template** for configuration files.  
- ✅ Include **handlers** (separate from tasks).  
- ✅ User should be able to execute role on **Ubuntu / CentOS / both**.  

---

## 📂 **Directory Structure**
Assignment5/
├── deploy_nginx.yml
├── inventory.ini
├── nginx_role/
│ ├── defaults/
│ │ └── main.yml
│ ├── handlers/
│ │ └── main.yml
│ ├── tasks/
│ │ └── main.yml
│ ├── templates/
│ │ └── nginx.conf.j2
│ └── vars/
│ └── main.yml



---

## ⚙️ **Inventory File** (`inventory.ini`)
```ini
[ubuntu]
localhost ansible_connection=local

# If you also have CentOS VM, add:
#[centos]
#YOUR_CENTOS_IP ansible_user=centos ansible_ssh_private_key_file=~/Downloads/your-key.pem
📜 Playbook (deploy_nginx.yml)

---
- name: Deploy Nginx on selected OS
  hosts: all
  become: yes
  roles:
    - nginx_role
📦 Role Files
🔹 1. Defaults (nginx_role/defaults/main.yml)

# For Ubuntu (default repo version)
nginx_package_ubuntu: "nginx"

# For CentOS
nginx_package_centos: "nginx"

# Common variables
nginx_service: "nginx"
nginx_config_path: "/etc/nginx/nginx.conf"
🔹 2. Tasks (nginx_role/tasks/main.yml)

---
- name: Detect OS type
  set_fact:
    is_ubuntu: "{{ ansible_facts['os_family'] == 'Debian' }}"
    is_centos: "{{ ansible_facts['os_family'] == 'RedHat' }}"

- name: Update apt cache (Ubuntu only)
  apt:
    update_cache: yes
  when: is_ubuntu

- name: Install Nginx
  package:
    name: "{{ nginx_package_ubuntu if is_ubuntu else nginx_package_centos }}"
    state: present

- name: Copy Nginx configuration from template
  template:
    src: nginx.conf.j2
    dest: "{{ nginx_config_path }}"
  notify: Restart Nginx

- name: Ensure Nginx is running
  service:
    name: "{{ nginx_service }}"
    state: started
    enabled: yes
🔹 3. Handlers (nginx_role/handlers/main.yml)
 
---
- name: Restart Nginx
  service:
    name: "{{ nginx_service }}"
    state: restarted
🔹 4. Template (nginx_role/templates/nginx.conf.j2)

user www-data;
worker_processes auto;
pid /run/nginx.pid;

events {
    worker_connections 1024;
}

http {
    sendfile on;
    include       /etc/nginx/mime.types;
    default_type  application/octet-stream;

    server {
        listen 80;
        server_name localhost;

        root /var/www/html;
        index index.html;

        location / {
            try_files $uri $uri/ =404;
        }
    }
}
▶️ Run the Playbook

ansible-playbook -i inventory.ini deploy_nginx.yml