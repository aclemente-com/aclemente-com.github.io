# aclemente.com

Marketing, support and privacy pages for Anthony Clemente's iPhone games (Harbor Hoist, Gravel Haulers).

## Tech stack

- Plain HTML5 and CSS, one small inline script (home page screenshot arrows). No build step, no frameworks, no libraries.
- Fonts: the visitor's system rounded font (SF Pro Rounded on Apple devices), nothing downloaded.
- `appstore-badge.svg`: Apple's official black "Download on the App Store" badge (US-UK, from toolbox.marketingtools.apple.com). Never recolor, crop or stretch it; keep it at least 40px tall.
- Browser support: any current browser. The screenshot strip uses CSS scroll-snap (Safari 11+, Chrome 69+, Firefox 68+).
- Hosting: aclemente.com is on Bluehost (Apache), updated by uploading files with FileZilla to `/public_html/aclemente`. GitHub Pages (aclemente-com.github.io) still serves a copy from this repo; pushing updates only that copy.

## App Store campaign links

Every App Store link carries App Analytics campaign codes: `?pt=129797760&ct=<campaign>&mt=8` (`pt` is the developer provider token, not secret).

- `site-home`: badges on the home page
- `site-page`: every link on a game's own pages (badge, nav, footer, support)
- `site-banner`: the Smart App Banner (`affiliate-data=pt=...&ct=site-banner` in the `apple-itunes-app` meta tag)

Use the same names for both games; App Analytics keeps each app's numbers separate. New ad placements get their own lowercase name (for example `instagram-dec`).
