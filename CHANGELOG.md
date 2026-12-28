# Changelog – Energipilot companion

[![Buy me a coffee at ko-fi.com](https://storage.ko-fi.com/cdn/kofi3.png?v=6)](https://ko-fi.com/clahen86)

Like it? A coffee helps me keep making it – thank you! ☕



## 1.17.2 – 2026-12-28
- The "has moved" repair: staying on this repository is fine, it gets the same updates. To switch: delete the integration, remove this repository, download Energy Pilot from Energy-pilot and add the integration again

## 1.17.1 – 2026-12-28
- The "has moved" repair gives the steps in the right order: add the Energy-pilot repository and download Energy Pilot from it first. Removing this repository first uninstalls the integration

## 1.17.0 – 2026-12-28
- Moved: Energy Pilot is now one repository. In HACS add https://github.com/Clahen86/Energy-pilot (type Integration) instead of this one – a repair in Home Assistant says so. This version keeps working as before
- Adding the integration installs, starts and connects the Energy Pilot app for you when it isn't there yet (Home Assistant OS / Supervised)

## 1.16.0 – 2026-12-28
- New action "Planned run" (`energy_pilot.planned_run`): tell Energy Pilot that Home Assistant will start a machine itself (the dishwasher at the time "Best start time" gave). It shows on the Now page and counts in the plan; it starts nothing. Needs Energy Pilot 1.56.0 (#228)

## 1.15.1 – 2026-12-26
- Battery minimum can be set to 0 % (needs Energy Pilot 1.50.4), and 0 % no longer shows as 10 %

## 1.15.0 – 2026-12-25
- Dashboard card: the clouds and fog of Energy Pilot 1.49.0 reach the card

## 1.14.0 – 2026-12-24
- New "Away" switch and "Home again" date: turn Away on when you leave, and the plan counts on standby use only until you're home again (needs Energy Pilot 1.45.0)

## 1.13.0 – 2026-12-22
- "Next car charge" (named after the first car) shows only that car's next charge, not the next charge of any car (#274)

## 1.12.0 – 2026-12-21
- The first car's entities are named after the car too ("Polestar 4: Charge now"), like the other cars' - the entity ids stay the same, so dashboards and automations keep working

## 1.11.0 – 2026-12-18
- The plan sensor has a forecast attribute: battery level, battery power, grid, house, sun and price for the next 24 hours, slot by slot - for your own graphs
- Polish translation

## 1.10.1 – 2026-12-13

- The dashboard card can show Energy Pilot's new wide scenes and the holographic battery level: the companion now passes those pictures on too
- Needs Energy Pilot 1.13.0

## 1.10.0 – 2026-12-12

- The dashboard card can show Energy Pilot's new designs (Holographic, Realistic, Nature): the companion now passes the scene pictures on from the app – only those files, nothing else
- Needs Energy Pilot 1.12.0

## 1.9.1 – 2026-12-11

- Fixed: the once-a-minute Repairs check now runs in Home Assistant's own loop (1.9.0 ran it outside, which Home Assistant warns can make it unstable). Please update

## 1.9.0 – 2026-12-11

- Warnings from Energy Pilot's own check show in Home Assistant's Repairs, and go away by themselves when fixed
- A Repairs message when Energy Pilot hasn't answered for 15 minutes
- Download diagnostics (numbers and modes only – no addresses, ids or names)
- Reconfigure: change Energy Pilot's address without removing the integration

## 1.8.1 – 2026-12-11

- Energy Pilot's icon on the integration's page in Home Assistant

## 1.8.0 – 2026-12-11

- New action energy_pilot.best_start: give how long an appliance runs (and its kWh or when it must be done), and it answers with the cheapest start time from Energy Pilot's plan, your own sun counted - for your own buttons and scripts. It starts nothing itself

## 1.7.0 – 2026-12-06

- **Phone links**: opens Energy Pilot straight from your phone's home screen at /energy_pilot/app/<link>/, without the Home Assistant login. The links are made in the Energy Pilot app under Settings → "On your phone"; each may only view or also change things, and can be deleted on its own
- Needs Energy Pilot 1.1.0

## 1.6.2 – 2026-12-01

- Italian: the sensors, buttons and actions now have Italian names too

## 1.6.1 – 2026-11-30

- The sensor "House use today" no longer counts as a meter in Home Assistant's statistics: it is today's use so far plus the forecast for the rest of the day, and every small dip was taken for a new meter. Old wrong totals can be removed under Developer tools → Statistics
- Needs Energy Pilot 0.130.6

## 1.6.0 – 2026-11-29

- **Guard**: with a Tesla Powerwall or an Enphase battery, Home Assistant puts the battery back to normal by itself if the Energy Pilot app hasn't answered for 10 minutes – once, only plain settings (numbers, selects, switches), kept over a restart of Home Assistant, with a notification. When the app answers again it takes over as before
- Needs Energy Pilot 0.130.0

## 1.5.0 – 2026-11-29

- New action **energy_pilot.charge_to**: fill the battery to a level by a time, with an optional date – in the cheapest hours before it, once. For automations, e.g. before a planned power cut. **energy_pilot.cancel_charge_to** drops it
- Needs Energy Pilot 0.128.0

## 1.4.1 – 2026-11-29

- **Cheapest hour** shows the cheapest coming hour – before, it could show the first of the cheapest hours
- Works with older Energy Pilot versions too; the fix needs Energy Pilot 0.127.0

## 1.4.0 – 2026-11-28

- **Ask your AI about Energy Pilot** in your own words – "can I start the dishwasher now?", "why isn't the battery charging?", "how much did we save this month?". Gives Home Assistant's AI assistants (Google, ChatGPT, Claude or a local one) tools to look it up: what Energy Pilot does now and why, the plan, the cheapest start for an appliance, the car and the savings. Turn on **Energy Pilot** once in the assistant's settings (Settings → Voice assistants → the assistant → the AI's options). Only reads, never controls
- Needs Energy Pilot 0.124.0

## 1.3.0 – 2026-11-25

- New **Car in charger** select for each charger when you have a list of cars in the app: shows the car Energy Pilot found, and lets you pick another (also from an automation)
- Needs Energy Pilot 0.110.0

## 1.2.0 – 2026-11-25

- Every extra car (charger 2, 3 …) gets its own entities, named after the car: **Charge now**, **Ready at**, **Charge to** (with the car's battery level picked in the app, else **At most**), **100 % for next trip** and **Next charge**
- Add, remove or rename a car in the app and its entities follow by themselves
- Needs Energy Pilot 0.109.0

## 1.1.1 – 2026-11-25

- English names: the integration, its device and the setup are called Energy Pilot (existing entity ids stay)

## 1.1.0 – 2026-11-23

- New entities: **Problem** (on when something needs a look), **Price level** (cheap / normal / dear) and **Battery health**
- The README shows the card's views and all the entities

## 1.0.0 – 2026-11-23

- First release from the Marketplace (HACS): the same entities and buttons as before, and the dashboard card served by the integration itself
