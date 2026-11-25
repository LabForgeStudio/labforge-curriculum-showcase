# Lab 01: Linux Permissions & Access Control
## Instructor Lecture Outline & Teaching Slides Guide

**Course Module:** System Administration & Security Foundations  
**Certification Alignment:** CompTIA Linux+ (XK0-005 Domain 2.0), A+ Core 2 (220-1102 Domain 2.0)  
**Suggested Lecture Time:** 20–30 Minutes (Pre-Lab Instruction)  
**Recommended Lab Time:** 45 Minutes hands-on  

---

## 1. Lecture Objectives & Hook (3 Minutes)

### The Hook: The $10,000 "chmod 777" Mistake
* **Real-World Incident:** A developer encounters a "Permission denied" error on a web application upload directory. Frustrated, they execute `sudo chmod -R 777 /var/www/html`. Forty-eight hours later, an attacker discovers an arbitrary file upload vector, writes a web shell, and deletes customer databases.
* **Core Takeaway:** "Permissions are not roadblocks to bypass—they are structural security controls. In this module, we replace brute-force permission hacking with precision access control."

### Learning Objectives
By the end of this lecture and lab, students will be able to:

1. Decode the 10-character Linux permission string (`-rwxr-xr-x`).
2. Calculate and convert between octal numeric notation (755, 644, 750) and symbolic notation (`u=rwx,g=rx,o=`).
3. Differentiate between file permissions and directory permissions (traversal vs. read).
4. Apply user and group ownership using `chown`.
5. Identify security risks of world-writable directories and protect them with the sticky bit (`chmod +t` / `1777`).

---

## 2. Whiteboard Architecture & Visual Diagrams (7 Minutes)

### Diagram A: Anatomy of the Permission String
Draw the 10 characters across the top of the whiteboard:
```text
  [ - ] [ r w x ] [ r - x ] [ r - - ]
    |       |         |         |
    |       |         |         +---> Others (World / Everyone else)
    |       |         +-------------> Group (appteam)
    |       +-----------------------> User Owner (appuser)
    +-------------------------------> File Type (- = regular file, d = directory, l = symlink)
```

### Diagram B: The Octal Binary Matrix
Demonstrate binary bit weighting for each triplet:
```text
  Bit:     Read (r)   Write (w)   Execute (x)     Total
  Weight:     4           2            1
  -----------------------------------------------------
  rwx   =     4     +     2     +      1        =   7
  rw-   =     4     +     2     +      0        =   6
  r-x   =     4     +     0     +      1        =   5
  r--   =     4     +     0     +      0        =   4
  ---   =     0     +     0     +      0        =   0
```
* **Instructor Tip:** Ask class for quick rapid-fire calculations: "What is 640?", "What is 750?", "What is 600?".

---

## 3. Core Teaching Segments (15 Minutes)

### Segment 1: Files vs. Directories — The Critical Difference
* **Key Misconception:** Students assume `x` (execute) on a directory allows running a script.
* **Concept Clarification:**
  * **On a file:** `r` = read contents; `w` = modify contents; `x` = execute binary/script.
  * **On a directory:** `r` = list directory contents (`ls`); `w` = create or delete files inside; `x` = search/traverse into the directory (`cd`, access known filenames).
* **Live Terminal Demonstration:**
  ```bash
  # Show what happens when a directory lacks execute:
  chmod 644 /testdir
  cd /testdir     # Result: Permission denied!
  chmod 755 /testdir
  cd /testdir     # Success
  ```

### Segment 2: Ownership Architecture (`chown user:group`)
* **Concept:** Every process runs under an effective UID (User ID) and GID (Group ID). The Linux kernel evaluates permissions in strict order:
  1. Is the executing process the **owner**? If yes, apply user permissions and STOP.
  2. If not owner, is the executing process in the **group**? If yes, apply group permissions and STOP.
  3. If neither, apply **other** permissions.
* **Trap for Students:** If the owner has `---` but other has `rwx`, the owner is denied access! Linux does not fall through to `other` if you match `owner`.
* **CLI Syntax:**
  ```bash
  chown appuser:appteam /opt/secure_app/run.sh
  chown -R appuser:appteam /opt/secure_app/data
  ```

### Segment 3: The Sticky Bit & Shared Directories
* **Problem:** If a directory has `777` (e.g., `/tmp` or shared `/opt/secure_app/logs`), any user can delete or rename *another user's* files.
* **Solution:** The Sticky Bit (`chmod +t` or octal `1777`).
* **Enforcement:** In a sticky directory, only the file owner, directory owner, or `root` can delete/rename files.
* **Notation:** Represented as `t` at the end of the permission string (`drwxrwxrwt`).

---

## 4. Common Student Stumbling Blocks & Proactive Remedies

| Stumbling Block | Why Students Get Confused | How to Address in Lecture |
| :--- | :--- | :--- |
| Conflating `chmod` and `chown` | Both start with `ch` | Emphasize: `chmod` changes **MODES** (permissions: r/w/x); `chown` changes **OWNERS** (users/groups). |
| Forgetting Group syntax | Typing `chown appuser appteam file` | Teach the delimiter: colon (`user:group`) or dot (`user.group`). |
| Directory execution failure | Files inside readable, but `cd` fails | Reiterate: "Without execute (`x`), a directory is locked from entry." |
| World-writable complacency | "777 makes it work quickly" | Stress least-privilege: "777 in production is an instant finding on any security audit." |

---

## 5. Transition to Hands-On Lab (5 Minutes)

### Scenario Briefing
* "You are onboarding as a Junior Systems Administrator at LabForge Studios. A production application in `/opt/secure_app` failed during overnight startup."
* "The application runs under the service account `appuser` (member of `appteam`), but the files are owned by `root` with incorrect modes."
* "Your job: systematically inspect, diagnose, reassign ownership, configure numeric and symbolic permissions, and secure the shared log directory with the sticky bit."

### Lab Verification Gate
* Instruct students to verify their work using the provided validation script:
  ```bash
  bash test_solution.sh
  ```
* Explain that the lab environment includes automated assertion testing (18 pass/fail checks) that must all pass.

---

## 6. Post-Lab Synthesis & Debrief Questions

1. **Question:** "Why did changing the ownership of `run.sh` to `appuser` not fix the problem until we also ran `chmod 750`?"
   * *Target Answer:* Ownership establishes *who* the rules apply to, but if the owner bits are `644`, the owner still lacks execution privilege (`x`).
2. **Question:** "What is the difference between `chmod 775` and `chmod 777` on a shared data directory?"
   * *Target Answer:* `775` restricts write access to members of the authorized group (`appteam`), while `777` gives write and delete privileges to every untrusted user on the host.
3. **Question:** "Where in standard Linux systems is the sticky bit mandatory?"
   * *Target Answer:* `/tmp` and `/var/tmp`, because all local processes write temporary data there.
