# Excel Dashboard Blueprint (3 Tabs)

1. **`Overview` (Executive KPIs)**
   - Cards: Total Registrations, Check-in Rate %, Budget Utilisation %, Cost per Actual Attendee (INR), Median CSAT.
   - Visuals: Stacked bar (Budget vs. Actual by Track), Combo chart (Registrations vs. Check-in Rate by Channel).
2. **`Statistical_Tests` (Validation)**
   - Chi-square test comparing `checked_in` across `channel_name` (`=CHISQ.TEST(actual_range, expected_range)`).
   - 95% Wilson/normal confidence intervals for check-in rate on high-volume channels.
   - Flag any segment with `N < 30` as directional only.
3. **`Action_Log`**
   - Owner, target metric, expected lift, status, and post-event verification date.
