# Marketing kit

Everything uses the working name **Under the Tree**. Search the folder for it to rename.

| | File | What it is |
|---|---|---|
| 1 | `1-name-and-message.md` | Name options, the one-line promise, who it's for, key benefits, voice and ready-to-paste descriptions |
| 2 | `site/index.html` | Landing page with a waitlist sign-up (saves emails to Supabase) |
| 3 | `printable/gift-budget-planner.pdf` | Free 2-page printable: budget by person + gift tracker. `.html` is the editable source |
| 4 | `4-content-pack.md` | 10 Pinterest pins, 5 short-video scripts, a community post template and 3 emails |
| 5 | `site/feedback.html` | Feedback form to send friends on December 26 (saves answers to Supabase) |
| | `waitlist-and-feedback.sql` | Run once in Supabase to create the `waitlist` and `feedback` tables |
| | `site/app-*.png` | App screenshots with made-up family names, for the site and posts |

## Setup, in order

1. **Create the tables.** In Supabase: SQL Editor → New query → paste `waitlist-and-feedback.sql` → Run. Visitors can only add entries, never read them. You see them in the Table Editor and can export to CSV.
2. **Put the site online.** On Netlify: Add new site → Deploy manually → drag the `site` folder in. That gives you a free `something.netlify.app` address with:
   - the landing page at `/`
   - the feedback form at `/feedback.html`
3. **Fill in the placeholders** marked [LIKE THIS]: launch year, your contact email, your website in the printable footer, and the quote on the landing page (once you have a real one).
4. **Send the feedback form** to friends who used the tracker this season, ideally around December 26.
5. **Re-export the printable** after editing its footer: open `printable/gift-budget-planner.html` in Chrome → Print → Save as PDF, with "Background graphics" turned on and margins set to None.

## Notes

- The landing page has a placeholder quote section. Replace it with a real quote from the feedback form (only where they ticked "you can quote me"), or delete the section until you have one.
- The site uses the same Supabase project and public key as the app, so row-level security matters: run `supabase-security.sql` from the repo root too.
