
# 🗄️ SQL Server DBA Labs

### Hands-on SQL Server Administration | Performance Tuning | Backup & Recovery | HA/DR

Welcome to my SQL Server Database Administration laboratory repository!

This repository documents my hands-on learning journey as I refresh and expand my SQL Server DBA skills, building on my previous professional experience in database administration and IT consulting.

The goal is to develop a structured technical portfolio covering SQL Server administration, troubleshooting, performance optimisation, security, backup and recovery, and high availability.

Each laboratory will include practical scripts, technical documentation, test results, and lessons learned.

---

## 🎯 Project Objectives

The main objectives of this repository are:

- Strengthen my SQL Server database administration knowledge.
- Practice essential daily DBA operations.
- Develop troubleshooting and performance tuning skills.
- Explore modern SQL Server features and best practices.
- Build practical experience with High Availability and Disaster Recovery.
- Document technical procedures and solutions.
- Prepare for advanced database administration and Microsoft DP-300 certification studies.

---

## 🖥️ Laboratory Environment

My laboratory is being developed using virtual machines to simulate SQL Server administration scenarios.

| Component | Technology |
|---|---|
| Virtualisation | Oracle VirtualBox |
| Operating System | Windows Server 2022 |
| Database Engine | SQL Server Developer Edition |
| Management Tool | SQL Server Management Studio (SSMS) |
| Primary Server | SQL01 |
| Secondary Server | SQL02 (planned for HA/DR exercises) |
| Cloud Platform | Microsoft Azure (future laboratories) |

*The environment is currently being configured and validated. Specifications may change as the laboratories evolve.*

---

## 📚 Learning Roadmap

My initial studies are based on the **Power Tuning — Tarefas do Dia a Dia de um DBA** course, combined with independent research, Microsoft documentation, and practical exercises.

### Phase 1 — SQL Server DBA Fundamentals

| Module | Topic | Status |
|---|---|---|
| 01 | Installation & Configuration | 🔄 In Progress |
| 02 | Security & Access Management | ✅ Completed |
| 03 | Database Administration | 🔄 In Progress |
| 04 | Backup & Restore | ⏳ Planned |
| 05 | SQL Server Agent & Jobs | ⏳ Planned |
| 06 | Performance Tuning | ⏳ Planned |
| 07 | Monitoring & Alerts | ⏳ Planned |
| 08 | High Availability & Disaster Recovery | ⏳ Planned |

### Phase 2 — Advanced Database Administration

After completing the foundational modules, the next topics will include:

- Advanced SQL Server performance tuning.
- Execution plans and query optimisation.
- Query Store and Extended Events.
- Index maintenance and statistics.
- Advanced troubleshooting and monitoring.
- SQL Server automation with PowerShell.
- Always On Availability Groups.
- Disaster recovery planning and testing.

### Phase 3 — Azure SQL & DP-300

The next stage will focus on cloud database administration, including:

- Azure SQL Database.
- Azure SQL Managed Instance.
- SQL Server on Azure Virtual Machines.
- Azure database security and monitoring.
- Backup, recovery, and high availability in Azure.
- Database migration strategies.
- Microsoft DP-300 certification preparation.

---

## 🧪 Laboratory Documentation

Each laboratory will follow a consistent documentation structure.

### 1. Objective

Describe the technical problem or administration task being studied.

### 2. Environment

Document the SQL Server version, operating system, tools, and prerequisites.

### 3. Implementation

Explain the procedures and include the T-SQL scripts used during the exercise.

### 4. Validation

Verify that the procedure worked as expected and record the results.

### 5. Troubleshooting

Document errors, unexpected behaviour, investigations, and solutions.

### 6. Lessons Learned

Summarise the knowledge acquired and identify possible improvements.

---

## 🛠️ Technologies & Tools

**Current Laboratory Technologies**

- Microsoft SQL Server
- Transact-SQL (T-SQL)
- SQL Server Management Studio
- Windows Server
- Oracle VirtualBox
- Git & GitHub

**Planned Learning Areas**

- Microsoft Azure SQL
- PowerShell for DBA automation
- Advanced SQL Server monitoring
- High Availability and Disaster Recovery

---

## 🧪 Hands-on Laboratories

| Laboratory | Description | Status |
|---|---|---|
| [SQL Server Security & Access Management](labs/02-security-access/) | Authentication, logins, users, roles, GRANT, DENY, REVOKE, stored procedures, views, and cross-database access | 🧪 Documented — Retest Pending |
| [SQL Server Constraints](labs/03-database-administration/01-constraints/) | PRIMARY KEY, FOREIGN KEY, UNIQUE, CHECK, DEFAULT, NOT NULL, ALTER TABLE and constraint validation | ✅ Completed |
| [SQL Server Database Mail](labs/07-monitoring-alerts/01-database-mail/) | Database Mail configuration, SMTP connectivity and monitoring | ✅ Completed |

---

---

## 📈 Project Progress

This repository is an ongoing technical learning project.

Laboratories will be published progressively as I complete each topic, execute the corresponding exercises, and validate the results.

The objective is to maintain clear, reproducible technical documentation that demonstrates practical database administration knowledge.

---

## ⚠️ Disclaimer

All scripts and exercises are intended for educational purposes and should be tested in isolated development environments.

Always review scripts before executing them in production.

No confidential client information, production credentials, or sensitive database data will be published.

---

## 📖 References

- [Microsoft SQL Server Documentation](https://learn.microsoft.com/en-us/sql/sql-server/)
- [Microsoft Learn — DP-300 Study Guide](https://learn.microsoft.com/en-us/credentials/certifications/resources/study-guides/dp-300)
- [Power Tuning — Tarefas do Dia a Dia de um DBA](https://cursos.powertuning.com.br/course/tarefas-do-dia-a-dia-de-um-dba)

This repository contains independent study notes and laboratory implementations and is not an official Power Tuning training repository.

---

## 👨‍💻 About the Author

**Matheus Cruz**

SQL Server DBA | Database Administration | Performance Tuning

IT professional based in Dublin, Ireland, with previous experience in SQL Server database administration and IT consulting.

Currently expanding my knowledge through practical SQL Server laboratories, modern database administration technologies, and Azure SQL studies.

**Connect with me:**

- [GitHub](https://github.com/MatheusCruz23)
- [LinkedIn](https://www.linkedin.com/in/matheuscruzpereira/)

---

*Learning through practice, troubleshooting, and continuous improvement.*
