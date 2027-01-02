# Check-in alerts by e-mail (SOL-01, decision 11): what is built, what waits for Abhishek

*2-Jan-2027.*

## What is built (switched off)

* **Server** (`worker/src/checkin.js`, routes in `worker/src/index.js`): one Cloudflare Durable Object per check-in
  with an alarm at *check-in time + grace* (10, 15 or 30 minutes, the traveler's choice).  If the traveler has
  not answered by then, the server sends **one** e-mail to the contact: the planned time, how long ago the phone
  was last in touch (a phone that went quiet before the time is said apart from a missed check-in), the last
  known location with its time and accuracy (only if the traveler chose to share it), the plan, what to do, and
  a link to stop all TravelBuddy e-mail.  The state changes before the e-mail, so a retried alarm cannot send
  it twice.  Answered, extended or cancelled in time: nothing is sent and everything is deleted.  A missed one
  is kept a day so the phone can show it was sent, then deleted.
* **The contact confirms once.**  The first time a traveler names an address, it gets a short e-mail with a
  Confirm link.  Links open a page with a button; only the button's POST confirms or stops, so a mail scanner
  that opens links changes nothing.  No check-in can name an unconfirmed address.  Confirmation e-mails are
  limited (3 per phone, 2 per address and 6 per network a day), and names may contain letters only, so the app
  cannot be used to send links to strangers.  **Stop** forgets the address at once and blocks it for good,
  including a check-in already running.  A confirmed address nobody uses for a year is forgotten.
* **The switch** `CHECKIN_ENABLED` (wrangler.toml) stops new contacts and new check-ins.  A check-in already
  running can always be answered, extended or ended, so switching off never leaves a traveler unable to say
  they are safe.
* **App** (`app/lib/safety/checkin*.dart`, Help > Check-in): the contact, the time (30 min, 1 h, 2 h, 4 h or
  a time picked on the clock, 5 minutes to 24 hours ahead), the grace, the plan, whether to include the
  location; a running check-in with its time, time left, when the contact is e-mailed, *I'm safe* and *Add 30
  minutes*; reminders on the phone 10 minutes before and at the time; which channels exist and whether each
  was sent.  **SMS and a notification to the contact's own app are shown as "not available yet"**: they are
  not built.  While the app is open it tells the server it is still in touch every ten minutes (with the
  position, if shared).  Delete everything ends a running check-in first; the data export includes the contact
  and the running check-in (never its secret).  Lina can only open the page.
* Tests: `worker/test/checkin.test.js` (server, with a stand-in for the e-mail service and the alarms),
  `app/test/safety/checkin_test.dart`, BDD *Going back alone at night* in
  `app/test/bdd/features/safety_and_people.feature`.

## What Abhishek does to switch it on (nothing costs money until he chooses a paid plan)

The sender is **support@radarsuite.org** (decision 11).  The server code uses **Resend**'s HTTP API (one
`POST https://api.resend.com/emails` per e-mail); another provider is a small change in `sendEmail`.

1. Create the e-mail sending account yourself (Resend, or tell me another provider first) and **check its
   current free allowance and prices on its own pricing page before agreeing to anything**.  At TravelBuddy's
   scale the volume is tiny: one confirmation per new contact, one alert per missed check-in.
2. Add the DNS records the provider shows (SPF, DKIM, optionally DMARC) to **radarsuite.org**: only you can
   change that domain.  Wait until the provider says the domain is verified.
3. Create a sending key in the provider's dashboard and paste it into **Cloudflare > Workers > travelbuddy >
   Settings > Variables and Secrets** as a secret named `EMAIL_API_KEY`.  Never paste it in chat or into a file.
4. Tell me, and I change `CHECKIN_ENABLED` to `"true"` in `worker/wrangler.toml` (the deploy then adds the
   check-in Durable Object with migration `v2`), and run an end-to-end test to your own address.

## Known limits (said plainly)

* The e-mails to the contact are in **English** only for now; the app itself is in 18 languages.
* The phone cannot tell the server it is still in touch while the app is closed (iOS and Android do not let an
  app run freely in the background).  The e-mail therefore says *"no contact from their phone since …"* with
  the last time the app was open, rather than guessing.
* It does not call emergency services, and the page and Lina say so.
