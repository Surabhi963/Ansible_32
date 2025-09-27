# 📘 Assignment-1 : **User & Project Management System with Ansible**
---

## 🎯 **Objective**
Design and implement a *comprehensive* **User & Project Management System** using **Ansible** that manages **users, groups, directories, permissions, and security policies**.

---

## 🛠️ **Requirements**

### 👥 **Team Structure**
- Create **Development Team** (*dev-team*)  
- Create **DevOps Team** (*devops-team*)  
- Create **Admin Group** (*admin-group*)  

---

### 👤 **Advanced User Management**
- Add **3 users per team** → total **9 users**.  
- Each user must have a **custom UID starting from 2000**.  
- Assign **different login shells** based on team role:  
  - *dev-team → /bin/bash*  
  - *devops-team → /bin/zsh*  
  - *admin-group → /bin/sh*  
- Implement **password policies with expiry**.  
- Grant **sudo access** for specific teams (e.g., devops-team, admin-group).  

---

### 📂 **Advanced Directory Structure**
- **Personal workspace** in home directory for each user.  
- **Team collaboration directories** with advanced permissions.  
- **Project-specific directories** for 3 projects:  
  - WebApp  
  - API  
  - Mobile  
- **Shared resources** directory accessible by *all teams*.  
- **Archive** directory with *read-only access* for completed projects.  

---

### 🔒 **Security & Permission Matrix**

| Area                  | Access Control                                                                 |
|------------------------|-------------------------------------------------------------------------------|
| **Personal Workspace** | Owner → full access, Team → read access                                       |
| **Team Directories**   | Team → full access, Other Teams → read-only                                   |
| **Project Directories**| Project Leads → full access, Assigned Teams → read/write, Others → read-only  |
| **Shared Resources**   | All Teams → read/write                                                        |
| **Archive**            | All Users → read-only                                                         |
| **Admin Areas**        | Only **admin-group** → full access                                            |

---

## 📜 **Implementation Approach**

### 1️⃣ **Inventory File** (`inventory.ini`)
```ini
[servers]
localhost ansible_connection=local

