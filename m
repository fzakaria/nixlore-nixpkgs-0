From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.icalendar: 7.3.0 -> 7.3.2
Date: Fri, 04 Dec 2026 01:13:09 +0000
Message-ID: <597263.c7397592199@nixpkgs.nixlore.dev>
In-Reply-To: <597263@nixpkgs.nixlore.dev>
References: <597263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597263#issuecomment-7397592199
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 597263`
Commit: [`40064812c1700654aa0202fe8f880ec999935730`](https://github.com/NixOS/nixpkgs/commit/40064812c1700654aa0202fe8f880ec999935730) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/40064812c1700654aa0202fe8f880ec999935730..pull/597263/head))
Merge: [`874cf2bd8efca9eb23c03c8e3c19ae296655e416`](https://github.com/NixOS/nixpkgs/commit/874cf2bd8efca9eb23c03c8e3c19ae296655e416)

Triggered by @iamanaws (78835633)
Logs: https://github.com/iamanaws/nixpkgs-review-gha/actions/runs/47229926262/attempts/3

---
### `x86_64-linux`
:fast_forward: 1 package marked as broken and skipped:

- oncall
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 55 packages built:

- calcure
- autosuspend
- confy
- calendar-cli
- errands
- clockenstein
- gtg
- home-assistant-custom-components.calendar_export
- home-assistant-custom-components.waste_collection_schedule
- ical2orgpy
- icalendar-anonymizer
- ics-query
- froide
- khal
- mutt-ics
- froide-govplan
- inventree
- open-web-calendar
- pimsync
- nixpkgs-manual
- plann
- netboxPlugins.netbox-notices
- python313Packages.bokeh-sampledata
- python313Packages.django-scheduler
- python313Packages.django-ical
- python313Packages.icalendar
- python313Packages.icalendar-compatibility
- python313Packages.icalendar-searcher
- python313Packages.icalevents
- python313Packages.caldav
- python313Packages.mergecal
- python313Packages.recurring-ical-events
- python313Packages.x-wr-timezone
- python314Packages.bokeh-sampledata
- python314Packages.caldav
- python314Packages.django-ical
- python314Packages.django-scheduler
- python314Packages.hvplot
- python314Packages.icalendar
- python314Packages.icalendar-compatibility
- python314Packages.icalendar-searcher
- python314Packages.icalevents
- python314Packages.intake
- python314Packages.mergecal
- python314Packages.recurring-ical-events
- python314Packages.x-wr-timezone
- python313Packages.hvplot
- python313Packages.intake
- tests.home-assistant-components.caldav
- timeline
- todoman
- topydo
- xandikos
- yokadi
- tandoor-recipes

---
### `aarch64-linux`
:fast_forward: 1 package marked as broken and skipped:

- oncall
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 55 packages built:

- calcure
- autosuspend
- calendar-cli
- confy
- errands
- clockenstein
- gtg
- home-assistant-custom-components.calendar_export
- home-assistant-custom-components.waste_collection_schedule
- ical2orgpy
- icalendar-anonymizer
- ics-query
- froide-govplan
- khal
- mutt-ics
- froide
- nixpkgs-manual
- inventree
- pimsync
- open-web-calendar
- python313Packages.bokeh-sampledata
- plann
- netboxPlugins.netbox-notices
- python313Packages.django-ical
- python313Packages.django-scheduler
- python313Packages.icalendar
- python313Packages.icalendar-compatibility
- python313Packages.icalendar-searcher
- python313Packages.icalevents
- python313Packages.caldav
- python313Packages.mergecal
- python313Packages.recurring-ical-events
- python313Packages.x-wr-timezone
- python314Packages.bokeh-sampledata
- python314Packages.caldav
- python314Packages.django-ical
- python314Packages.django-scheduler
- python313Packages.hvplot
- python314Packages.icalendar
- python314Packages.icalendar-compatibility
- python314Packages.icalendar-searcher
- python314Packages.icalevents
- python314Packages.hvplot
- python314Packages.mergecal
- python314Packages.recurring-ical-events
- python314Packages.x-wr-timezone
- python313Packages.intake
- python314Packages.intake
- tests.home-assistant-components.caldav
- timeline
- todoman
- topydo
- xandikos
- yokadi
- tandoor-recipes

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 1 package marked as broken and skipped:

- oncall
:x: 4 packages failed to build:

- calendar-cli
- pimsync
- plann
- python314Packages.caldav
:white_check_mark: 40 packages built:

- calcure
- confy
- froide-govplan
- ical2orgpy
- icalendar-anonymizer
- ics-query
- khal
- mutt-ics
- nixpkgs-manual
- python313Packages.bokeh-sampledata
- python313Packages.caldav
- python313Packages.django-ical
- python313Packages.django-scheduler
- python313Packages.hvplot
- python313Packages.icalendar
- python313Packages.icalendar-compatibility
- python313Packages.icalendar-searcher
- python313Packages.icalevents
- python313Packages.intake
- python313Packages.mergecal
- python313Packages.recurring-ical-events
- python313Packages.x-wr-timezone
- python314Packages.bokeh-sampledata
- python314Packages.django-ical
- python314Packages.django-scheduler
- python314Packages.hvplot
- python314Packages.icalendar
- python314Packages.icalendar-compatibility
- python314Packages.icalendar-searcher
- python314Packages.icalevents
- python314Packages.intake
- python314Packages.mergecal
- python314Packages.recurring-ical-events
- python314Packages.x-wr-timezone
- tandoor-recipes
- timeline
- todoman
- topydo
- xandikos
- yokadi
