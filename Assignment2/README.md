# 📘 Ansible Assignment-2 : **Nginx & Apache Automation**

---

## 🎯 **Objective**
Automate **installation, configuration, and management** of Nginx and Apache servers across multiple nodes using **Ansible**, ensuring:

- Log file size control  
- Timed website rotations per team member  
- Reverse proxy setup  
- Controlled rolling updates using different strategies  

---

## 🛠️ **Tasks**

### 1️⃣ **Install Nginx on multiple servers**
- Deploy **Nginx** on all assigned servers (more than 2 nodes).  
- Ensure **log files** of Nginx do **not exceed 1 GB** per node.  

---

### 2️⃣ **Dynamic Website Hosting**
- Create **equal number of websites** as per your team members.  
- Each member's website should be **hosted for 2 hours only**, then rotate.  

| Time Interval | Website Content Displayed                     |
|---------------|----------------------------------------------|
| First 2 hrs   | `<team>.opstree.com` → Pooja website        |
| Next 2 hrs    | `<team>.opstree.com` → Shreyas website      |
| Next 2 hrs    | `<team>.opstree.com` → Chiraag website      |

---

### 3️⃣ **Install Apache**
- Deploy **Apache HTTP Server** on your nodes.  

---

### 4️⃣ **Configure Reverse Proxy**
- Configure **Nginx** to act as a **reverse proxy** to Apache after completing the timed website rotation.  

---

### 5️⃣ **Rolling Updates with Ansible**
- Run **Ansible commands** such that **worker nodes are updated one by one**, not all at once.  
- Use **different strategies** (`linear`, `free`, `serial`) to manage playbook execution across nodes.  

---

## 📜 **Implementation Approach**

1. **Inventory file** (`inventory.ini`) for all nodes.  

2. **Playbooks**:
   - `nginx_install.yml` → Install Nginx & control log file size  
   - `website_rotation.yml` → Rotate websites every 2 hours  
   - `apache_install.yml` → Install Apache  
   - `nginx_reverse_proxy.yml` → Configure Nginx as reverse proxy  

3. **Templates**:
   - Use **Jinja2 templates** for Nginx configuration and website content.  

4. **Handlers**:
   - Restart Nginx/Apache after configuration changes.  

5. **Strategies**:
   - Run tasks with `serial` and `strategy` keywords in playbooks to manage **node-wise updates**.  

---

## ▶️ **Commands Example**
```bash
# Run playbook on nodes one by one
ansible-playbook -i inventory.ini nginx_install.yml --limit webservers --forks 1

# Using serial and strategy
ansible-playbook -i inventory.ini website_rotation.yml --forks 2 -e "strategy=linear"

# Configure reverse proxy
ansible-playbook -i inventory.ini nginx_reverse_proxy.yml
