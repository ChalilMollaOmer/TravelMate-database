# TravelMate — Βάση δεδομένων για ομαδικά ταξίδια

Ομαδική εργασία στο μάθημα Βάσεις Δεδομένων (Δημοκρίτειο Πανεπιστήμιο Θράκης). Δικό μου κομμάτι ήταν η βάση δεδομένων.

## Τι καλύπτει
Χρήστες, ταξίδια, μέλη και προσκλήσεις, δραστηριότητες, ψηφοφορίες, σχόλια, έξοδα και επιμερισμό τους.

## Πίνακες
`user`, `trip`, `members`, `activities`, `votes`, `comments`, `expenses`, `expenses_share`

## Αρχεία
- `TravelMate_db.sql`: δομή και δοκιμαστικά δεδομένα (MariaDB)
- `TRAVEL_MATE.drawio`: διάγραμμα οντοτήτων–συσχετίσεων

## Εκτέλεση
```bash
mariadb -u root -p -e "CREATE DATABASE travelMate_db CHARACTER SET utf8mb4"
mariadb -u root -p travelMate_db < TravelMate_db.sql
```
