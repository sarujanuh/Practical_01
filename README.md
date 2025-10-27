# Practical 1 – Introduction to R, RStudio, Git, and Slack  
**Course:** 7COM1079 – Data Analysis and Collaboration Tools  

## Author  
**Name:** Sarujan Puvirajan  
**Student ID:** 24156736  
**Email:** [saru.contacts@gmail.com](mailto:saru.contacts@gmail.com)  
**Mobile:** +44 7466 289817  

---

## 🧠 Purpose of the Practical
The aim of this practical is to:
- Consolidate knowledge from lectures and tutorials.  
- Build practical programming and analytical skills using **R** and **RStudio**.  
- Learn collaboration tools commonly used in software development, especially **Slack** and **Git**.  

This session focuses on:
1. Installing and setting up Slack, R, RStudio, and Git.  
2. Learning to interact in the course’s Slack workspace.  
3. Importing, exploring, and analyzing datasets in RStudio.  
4. Writing and running your first R script.  

---

## 🧩 Software Requirements

| Software | Windows Download | macOS Download |
|-----------|------------------|----------------|
| **R** | [Download for Windows](https://cran.r-project.org/bin/windows/base/) | [Download for macOS](https://cran.r-project.org/bin/macosx/) |
| **RStudio** | [Download RStudio Desktop](https://posit.co/download/rstudio-desktop/) | [Download RStudio Desktop](https://posit.co/download/rstudio-desktop/) |
| **Git** | [Install Guide](https://github.com/git-guides/install-git) | [Install Guide](https://github.com/git-guides/install-git) |

---

## 💬 Setting Up Slack

1. Join the course Slack workspace via:  
   👉 [Join Slack Workspace](https://join.slack.com/t/7com1079-0901-2025/shared_invite/zt-3dxwjfujq-hhhszYa6kBgyMkqles7DaQ)  

2. Use your **University of Hertfordshire (UH)** email when signing up.  
3. In the workspace:  
   - Introduce yourself in `#introductions`.  
   - React to others’ posts using emojis.  
   - Try using `@username` to mention someone.  
   - Customize your notification preferences for comfort.  

---

## 🧮 Working with R and RStudio

### Interface Overview
- **Q1:** Scripts and data view.  
- **Q2:** Console – where you enter commands.  
- **Q3:** Environment – lists current variables.  
- **Q4:** Files, plots, packages, and help tabs.  

### Example Commands
```r
1 + 2
nrow(bad_drivers)
colnames(bad_drivers)
mean(bad_drivers$nDeadDriversPerBillMiles)
summary(bad_drivers$pcDeadAlcohol)
sd(bad_drivers$pcDeadAlcohol)
