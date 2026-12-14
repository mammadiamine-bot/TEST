# MAYDAN — training video: add a participant, activate, suspend

Video: `maydan-add-user-activate-suspend.mp4` (1:43, 1280×720, Arabic captions, no audio).
Recorded on 2026-12-14 against the live app https://maydann.base44.app with a temporary test account.

## Steps shown
1. Participant opens maydann.base44.app, signs in with their email, chooses "أنا مدرب رئيسي", fills the workspace name, clicks «اطلب مساحة العمل» → screen «بانتظار الموافقة».
2. Platform admin → «مساحات عمل المدربين» → tab «بانتظار الموافقة» → «موافقة» → account active.
3. After the training period → tab «نشطة» → «تعليق» (+ optional reason) → participant sees «مساحة العمل معلّقة». «إعادة تفعيل» restores access; data is kept.

## Verification (live, 2026-12-14)
| Step | Result | Evidence |
|---|---|---|
| New account lands on onboarding with no data access | pass | rd_*/wr_* = `__none__` |
| Pending screen | pass | screen recorded |
| Approve | pass | User.club_id set, rd_squad/wr_squad = club id; trainee opened the dashboard |
| Suspend | pass | rd_squad/wr_squad back to `__none__`; trainee sees «مساحة العمل معلّقة» |
| Reactivate | not executed | button shown; code path `admin_decide: reactivate` |

Notes:
- The workspace request in the test was written directly to the data (not by pressing the submit button) so the other admins of the app were not emailed. The form itself is shown live.
- There is **no automatic expiry**: suspension after 2 weeks is manual. Set a reminder.
- Cleanup done: test user deprovisioned, test Club and ClubMember deleted. AuditLog rows of the test remain as a trail.
