# Data Governance & Anonymisation Checklist

- [ ] Written permission from committee treasurer/lead or canteen operator before export
- [ ] Drop `name`, `email`, `phone`, `roll_no`, `upi_id`, and exact timestamps if re-identifiable
- [ ] Replace raw IDs with salted hashes or sequential surrogate keys (`attendee_sk`)
- [ ] Bucket continuous/sensitive fields (e.g., `age_band`, `spend_tier`, `slot_hour`)
- [ ] Suppress any slice with `n < 5` in public charts/case studies
- [ ] Keep raw exports offline/encrypted; commit only aggregated summaries or mock data
