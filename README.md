# Giant Coaster: Claim Your Seat (Episode 1 website)

Visitors type their Instagram handle and get a seat on the coaster. Every claim is saved, the
"Riders on board" counter goes up, and the newest riders show under "Just boarded".
Seats are given out in order (the first rider gets Seat 0001), and Seat 0808 is never given out.

The site is 1 file: `index.html`. The saving runs on Supabase (free plan).

Until you do step 2, the site runs in **preview mode**: it works and animates, but nothing is saved.

---

## Step 1: Create the database (about 5 minutes)

1. Go to **supabase.com** and sign up (free).
2. Click **New project**. Give it a name like `coaster-seats`, choose a database password
   (keep it private, the website never needs it), pick the region closest to your followers
   (Singapore for Malaysia), and create it.
3. In the left menu open **SQL Editor**, click **New query**, paste everything from
   `supabase-setup.sql`, and press **Run**. It should say "Success".

## Step 2: Connect the website to the database

1. In Supabase open **Project Settings > API** (or **Data API**).
2. Copy the **Project URL** (looks like `https://abcdxyz.supabase.co`).
3. Copy the **anon public** key. This key is safe to put in a website.
   **Never** use the `service_role` key, which is secret.
4. Open `index.html` in a text editor. Near the top, find `window.CONFIG` and fill it in:

```js
window.CONFIG = {
  supabaseUrl: 'https://abcdxyz.supabase.co',
  supabaseAnonKey: 'eyJhbGciOi...your anon public key...',
  instagram: 'yourinstagramhandle'
};
```

5. Save the file.

## Step 3: Put it online with your domain

Any host that serves plain HTML works. The easiest:

- **Netlify:** go to app.netlify.com/drop and drag the `coaster-seats` folder onto the page.
  Then go to **Domain management > Add a domain** and follow the steps to connect your domain.
- **Vercel** or **Cloudflare Pages:** create a project from the folder and add your domain
  the same way.
- **Your domain company's hosting** (Hostinger, Namecheap, etc.): upload `index.html` into
  `public_html` with their File Manager.

Then put the link in your Instagram bio and say "link in bio" in the Reel caption.

## Looking after it

- **See everyone who boarded:** Supabase > **Table Editor > riders**.
- **Remove a rude or fake handle:** select the row in the Table Editor and delete it.
  The seat number is not reused.
- **Download the list:** Table Editor > riders > **Export to CSV**.
- **Next episode:** each episode gets its own copy of this site with its own table, so the seat
  numbers start again at 0001.

## Good to know

- The page only asks for a handle. It never asks for a password, and nothing else is stored.
- It can't check that someone really follows you, or that a handle is really theirs.
  Anyone can type any handle, so keep an eye on the list.
- The handles and seat numbers of the newest riders are shown publicly on the page. Say so
  in your caption if you want to be extra clear.
