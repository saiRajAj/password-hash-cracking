# password-hash-cracking

## Project Overview
This project demonstrates how **weak passwords and insecure hash algorithms** can be compromised using industry-standard security auditing tools such as **Hashcat** and **John the Ripper**.

The project is conducted in a **controlled and ethical lab environment** using **self-generated password hashes**, with the objective of understanding password security weaknesses and learning how to enforce strong password policies.

This project focuses on **defensive cybersecurity learning**, not unauthorized access.

---

## Project Objectives
- Understand how passwords are stored as hashes
- Identify different hash algorithms
- Perform dictionary and brute-force attacks on weak hashes
- Analyze why weak passwords are dangerous
- Learn secure password storage best practices

---

## Concepts & Skills Learned

### Password Storage
- Plain text vs hashed passwords
- One-way hashing

### Hash Types Studied
- MD5
- SHA-1
- SHA-256 (theory)
- bcrypt (theory – not cracked)

### Cracking Techniques
- Dictionary attacks
- Brute-force concepts
- Hash identification
- Wordlist usage

### Defensive Security Learning
- Importance of strong passwords
- Salting and slow hashing
- Password policies
- Multi-Factor Authentication (MFA)

---

## Tools & Technologies
- Hashcat
- John the Ripper
- hashid
- RockYou wordlist
- Linux (Kali Linux / Ubuntu)
- Bash scripting

---

## Lab Setup (Ethical & Legal)

Only **self-created password hashes** are used.

### Sample Passwords
- `password123`
- `admin`

### Hash Generation
```bash
echo -n "password123" | md5sum
echo -n "admin" | sha1sum
