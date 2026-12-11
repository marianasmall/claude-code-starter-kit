# Stop the junk mail

Claude walks you through the three opt-outs that cover most unwanted postal mail in the US: the weekly coupon mailer, catalogs and ad mail from national marketers, and "pre-approved" credit card offers. Then a two-minute add-on for marketing email. Claude fills in the forms; you do the few steps that have to be a human. About 20 minutes, once.

## What you get

Three opt-outs submitted for your address, each one checked rather than assumed:

| Opt-out | What it stops | How long it lasts |
|---|---|---|
| **Save mailer** (save.com) | The weekly coupon packet addressed to your home, often with a "week of…" date on the front | Not stated; redo it if you move |
| **DMAchoice** (dmachoice.org) | Catalogs and promotional mail from national marketers you've never bought from | 10 years |
| **OptOutPrescreen** (optoutprescreen.com) | "You're pre-approved!" credit card and insurance offers | 5 years online, or permanent by mail |

Plus one calendar reminder about six weeks out to check it worked. Mail that was already printed keeps arriving for a while, so the real test comes later.

**What this doesn't stop:** catalogs from stores you've bought from (you have a relationship with them, so these lists don't apply), flyers addressed to "Resident" from local businesses, and political or nonprofit mail. The Variations section covers those.

## What you need

- **Claude with browser control.** In Claude Code that's the Claude in Chrome extension; on other surfaces, any setup where Claude can open and fill in web pages. Claude works in its own tabs, so when it's your turn, use the tab it names.
- **Your mailing address exactly as mail arrives**, unit number included. These lists match on address.
- **An email address for confirmations.** If you keep a separate address for shopping and sign-ups, use that one.
- **You, for about four steps.** Claude won't tick "I'm not a robot" boxes, type your Social Security number, or enter a password or card number. Those stay in your hands, by design. You'll be asked at the right moment.
- **Optional:** your SSN and date of birth for the credit card opt-out. The site lists them as optional, but in our experience the request went through only once the SSN was entered. You type it into the official form yourself; it never goes into the chat.

## Build it

1. **Start with the prompt below.** Replace the bracketed parts.

```
Help me stop junk mail at my address. Use my browser to work
through these three opt-outs, one at a time:

1. The Save mailer (save.com). Find their opt-out page from the
   site's own links, since old opt-out links go dead.
2. DMAchoice (dmachoice.org). Before registering, search my email
   for "DMAchoice". I may already have an account. If I do, log
   in with me and check the Manage My Mail page.
3. OptOutPrescreen (optoutprescreen.com), the 5-year electronic
   opt-out.
4. DMAchoice's free Email Preference Service, for each of my
   personal email addresses: [addresses]

My address: [street, unit, city, state, ZIP]
Email to use on forms: [address]

Fill in everything you can. Stop and tell me when it's my turn
(CAPTCHAs, passwords, payment, SSN), and tell me which tab to
use. After each one, check the confirmation page or email and
tell me whether it actually went through. When we're done, put a
reminder on my calendar for 6 weeks from now to check whether the
mail stopped.
```

2. **Save mailer.** Claude finds the opt-out through save.com → "Manage Mailings and Data," which leads to a privacy request form run by the mailer's parent company. Claude picks the opt-out request types (not "delete my data") and fills in your details. You tick the robot box and submit. A confirmation email arrives; Claude can find it and click the confirm link, or you can. **The request isn't processed until that email is confirmed.**

3. **DMAchoice.** If you've never registered, Claude fills in the sign-up form; you set a password and pay the small registration fee (it was about $8 for 10 years when we did this in December 2026). If the site says your email "already exists," you probably signed up years ago and forgot. Log in, then have Claude open **Manage My Mail**. An old account can be active and still set to *receive* everything; the profile page won't tell you that. Make sure it says "stop all unsolicited promotional mail" for your address.

4. **OptOutPrescreen.** Claude chooses "Electronic Opt-Out for 5 years" and fills in your name and address. You add your SSN and date of birth if you choose to, tick the human check, and click Confirm. There's a 15-minute timer, so do this one promptly. **Read the page you land on carefully:** it can say "submitted successfully" under a big "Error" heading. That counts as success. If it fails twice, call the number on the site's error page instead; the automated phone line does the same opt-out.

5. **The reminder.** Mailers are printed weeks ahead, so expect up to about six weeks of stragglers. The calendar check is where you find out whether each opt-out held.

## Email too

Email junk comes in three kinds, and only one has an opt-out list like the paper ones.

| Kind | Is there an opt-out list? | What works |
|---|---|---|
| Marketing email from companies you've never dealt with | Yes: DMAchoice's free **Email Preference Service** (dmachoice.org → email opt-out) | Register each personal address |
| Newsletters and stores you signed up for | No | Unsubscribe sender by sender: [recipe 15](15-inbox-unsubscribe-sweep.md) |
| Real spam and scams | No. The FTC has said since 2004 that there is no national "do not email" registry, and sites claiming to be one are themselves scams. | Mark it as spam in your mail app; don't reply or click links in it |

**Registering takes two minutes per address.** Claude can fill in the form. A verification code goes to that inbox and has to be entered within 60 minutes; if Claude is connected to that inbox, it can fetch the code for you. A second address may trigger a picture CAPTCHA, which is yours to click. When we did this in December 2026, the sign-up form said registration lasts ten years (an older FAQ page on the same site says six), and the confirmation page said email typically starts to drop off about two months after you register.

Limits: it only reaches marketers who use the list, and it doesn't cover work email. Each person registers their own address; the site says third-party requests can't be processed.

## Make it stick

- **Once is mostly enough.** The opt-outs last for years, so this isn't a weekly habit. The one moment to re-run it is **when you move**: these lists match on address, so a new address starts fresh. Ask Claude to "redo my junk mail opt-outs for my new address."
- **Save it as a command** if you help other people with this: put the prompt above in `.claude/commands/stop-junk-mail.md` and type `/stop-junk-mail`.
- **Keep the calendar check.** If something's still arriving at the six-week mark, the reminder should say which service to contact. Ask Claude to put that in the event description so you aren't hunting for it later.

## Variations

- **For a parent or relative.** Run it with them, on their accounts and their email, in a session where they're present for the human steps. These opt-outs are for the person who lives at the address; don't submit them on someone's behalf without their say-so.
- **Catalogs from stores you've bought from.** DMAchoice doesn't cover these. Photograph the back cover (the part with your mailing label and the customer number) and ask Claude to find that company's catalog opt-out page or customer service email. Claude drafts the request; you send it.
- **"Resident" flyers and one-off mailers.** Apps such as PaperKarma work from a photo of the mailer, one sender at a time. Useful for the stragglers after the big three are done.
- **Credit card offers, permanently.** The permanent option on OptOutPrescreen means printing, signing, and mailing a form. Ask Claude to prefill it and tell you where to send it.
- **Pair it with the inbox sweep.** The email opt-out above handles strangers; [recipe 15](15-inbox-unsubscribe-sweep.md) handles the newsletters you signed up for. The two fit in one sitting.
