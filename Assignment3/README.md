# Assignment 3 - Deploy Spring3HibernateApp on AWS using Ansible

---

## **Objective**

The goal of this assignment is to **set up an entire infrastructure on AWS** using Ansible and deploy the **Spring3HibernateApp**.  

This includes:

- Installing MySQL on a DB server  
- Installing JDK 11, Maven, and Tomcat on an App server  
- Building the Spring3HibernateApp WAR file using Maven  
- Deploying the WAR file to Tomcat  
- Starting Tomcat and accessing the application  

---

## **Architecture**

- **DB Server**: Ubuntu 22.04 LTS  
  - Software installed: MySQL  
  - IP: `98.84.150.251`  

- **App Server**: Ubuntu 22.04 LTS  
  - Software installed: JDK 11, Maven, Tomcat  
  - WAR deployed: Spring3HibernateApp  
  - IP: `18.232.147.76`  

**Ansible is used to automate all the installation and deployment tasks.**

---

## **Files and Directory Structure**

Assignment3/
│
├── inventory.ini # Ansible inventory file with DB and App server IPs
├── site.yml # Main Ansible playbook
├── roles/
│ ├── app/
│ │ └── tasks/
│ │ └── main.yml # App server tasks: JDK, Maven, Tomcat, build & deploy WAR
│ └── mysql/
│ └── tasks/
│ └── main.yml # DB server tasks: Install MySQL
└── README.md


---

## **Inventory File Example (`inventory.ini`)**

```ini
[db]
98.84.150.251 ansible_user=ubuntu ansible_ssh_private_key_file=~/sur.pem

[app]
18.232.147.76 ansible_user=ubuntu ansible_ssh_private_key_file=~/sur.pem

---


## **WAR File Deployed URL**

http://18.232.147.76:8080/spring3hibernate/
