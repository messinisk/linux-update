# ADR-0003: Metrics User Interface

- Status: Proposed
- Date: 2026-10-21
- Related RFC: RFC-0006 Operational Metrics
- Related ADR: ADR-0001 Operational Metrics Lifecycle
- Related ADR: ADR-0002 Metrics Storage Format

## Context

Το linux-update χρησιμοποιεί menu-driven διεπαφή χρήστη.

Οι βασικές λειτουργίες της εφαρμογής είναι προσβάσιμες
μέσω ιεραρχικών μενού και όχι μέσω command-line subcommands.

Η ενσωμάτωση του Operational Metrics module πρέπει να
ακολουθεί την υπάρχουσα φιλοσοφία του έργου.

---

## Problem

Οι λειτουργίες Metrics πρέπει να είναι:

- εύκολα προσβάσιμες,
- συμβατές με την υπάρχουσα διεπαφή,
- κατανοητές από τον χρήστη,
- συνεπείς με τα υπόλοιπα menus.

---

## Decision

Το Operational Metrics module θα ενσωματωθεί
ως ξεχωριστό υπομενού του κύριου μενού.

Δεν θα εισαχθεί νέο command-line interface.

Παράδειγμα:

linux-update

1) Package Manager Operations
2) Self Update
3) Version Information
4) Verify Installation
5) Metrics
6) Exit

---

## Metrics Menu

Metrics

1) Status
2) View Events
3) Generate Report
4) Clear Metrics
5) Back

---

## Metrics Status

Παρουσιάζει:

- Metrics Enabled
- Storage Location
- Event Count
- Storage Size

---

## View Events

Εμφανίζει τα αποθηκευμένα metrics.

Παρουσιάζονται μόνο τοπικά δεδομένα.

---

## Generate Report

Παράγει αναφορά βασισμένη σε:

- Command Reliability
- Command Usage
- Historical Events

---

## Clear Metrics

Διαγράφει τα αποθηκευμένα γεγονότα.

Η ενέργεια απαιτεί επιβεβαίωση χρήστη.

---

## Back

Επιστρέφει στο κύριο μενού.

---

## Consequences

### Positive

- Συμβατότητα με την υπάρχουσα αρχιτεκτονική.
- Συνεπής εμπειρία χρήστη.
- Καμία ανάγκη για νέο CLI parser.
- Απλή εκπαίδευση χρηστών.

### Negative

- Οι λειτουργίες Metrics δεν είναι προσβάσιμες
  ως ανεξάρτητα commands.