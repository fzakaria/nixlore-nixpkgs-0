From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.icalendar: 7.2.2 -> 7.3.0
Date: Wed, 11 Nov 2026 01:08:04 +0000
Message-ID: <586503.c6783912231@nixpkgs.nixlore.dev>
In-Reply-To: <586503@nixpkgs.nixlore.dev>
References: <586503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586503#issuecomment-6783912231
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 586503`
Commit: [`0b0c32b431badec0917cf96379717313c3c98309`](https://github.com/NixOS/nixpkgs/commit/0b0c32b431badec0917cf96379717313c3c98309) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0b0c32b431badec0917cf96379717313c3c98309..pull/586503/head))
Merge: [`d5b49fd3788966e10dfd070c240495c07cdda941`](https://github.com/NixOS/nixpkgs/commit/d5b49fd3788966e10dfd070c240495c07cdda941)

Triggered by @iamanaws (78835633)
Logs: https://github.com/iamanaws/nixpkgs-review-gha/actions/runs/42933619016/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages marked as broken and skipped:

- oncall
- netboxPlugins.netbox-notices
:x: 10 packages failed to build:

- froide-govplan
- froide
- home-assistant-custom-components.waste_collection_schedule
- inventree
- python313Packages.icalevents
- python314Packages.hvplot
- python314Packages.icalevents
- python314Packages.intake
- python313Packages.hvplot
- python313Packages.intake
:white_check_mark: 40 packages built:

- calcure
- calendar-cli
- autosuspend
- confy
- clockenstein
- errands
- gtg
- home-assistant-custom-components.calendar_export
- ical2orgpy
- khal
- mutt-ics
- open-web-calendar
- pimsync
- python313Packages.bokeh-sampledata
- python313Packages.django-ical
- python313Packages.django-scheduler
- python313Packages.icalendar
- python313Packages.icalendar-compatibility
- python313Packages.icalendar-searcher
- python313Packages.caldav
- python313Packages.mergecal
- python313Packages.recurring-ical-events
- python313Packages.x-wr-timezone
- python314Packages.bokeh-sampledata
- python314Packages.caldav
- python314Packages.django-ical
- python314Packages.django-scheduler
- python314Packages.icalendar
- python314Packages.icalendar-compatibility
- python314Packages.icalendar-searcher
- python314Packages.mergecal
- python314Packages.recurring-ical-events
- python314Packages.x-wr-timezone
- timeline
- todoman
- topydo
- xandikos
- yokadi
- tests.home-assistant-components.caldav
- tandoor-recipes

---
### `aarch64-linux`
:fast_forward: 2 packages marked as broken and skipped:

- oncall
- netboxPlugins.netbox-notices
:x: 10 packages failed to build:

- froide-govplan
- home-assistant-custom-components.waste_collection_schedule
- froide
- inventree
- python313Packages.icalevents
- python313Packages.hvplot
- python313Packages.intake
- python314Packages.icalevents
- python314Packages.intake
- python314Packages.hvplot
:white_check_mark: 40 packages built:

- calcure
- autosuspend
- calendar-cli
- errands
- confy
- clockenstein
- gtg
- home-assistant-custom-components.calendar_export
- ical2orgpy
- khal
- mutt-ics
- open-web-calendar
- pimsync
- python313Packages.bokeh-sampledata
- python313Packages.django-scheduler
- python313Packages.django-ical
- python313Packages.icalendar
- python313Packages.icalendar-compatibility
- python313Packages.icalendar-searcher
- python313Packages.caldav
- python313Packages.mergecal
- python313Packages.recurring-ical-events
- python313Packages.x-wr-timezone
- python314Packages.bokeh-sampledata
- python314Packages.caldav
- python314Packages.django-ical
- python314Packages.django-scheduler
- python314Packages.icalendar
- python314Packages.icalendar-compatibility
- python314Packages.icalendar-searcher
- python314Packages.mergecal
- python314Packages.recurring-ical-events
- python314Packages.x-wr-timezone
- timeline
- todoman
- topydo
- xandikos
- yokadi
- tests.home-assistant-components.caldav
- tandoor-recipes

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 1 package marked as broken and skipped:

- oncall
:x: 11 packages failed to build:

- calendar-cli
- froide-govplan
- pimsync
- python313Packages.caldav
- python313Packages.hvplot
- python313Packages.icalevents
- python313Packages.intake
- python314Packages.caldav
- python314Packages.hvplot
- python314Packages.icalevents
- python314Packages.intake
:white_check_mark: 29 packages built:

- calcure
- confy
- ical2orgpy
- khal
- mutt-ics
- python313Packages.bokeh-sampledata
- python313Packages.django-ical
- python313Packages.django-scheduler
- python313Packages.icalendar
- python313Packages.icalendar-compatibility
- python313Packages.icalendar-searcher
- python313Packages.mergecal
- python313Packages.recurring-ical-events
- python313Packages.x-wr-timezone
- python314Packages.bokeh-sampledata
- python314Packages.django-ical
- python314Packages.django-scheduler
- python314Packages.icalendar
- python314Packages.icalendar-compatibility
- python314Packages.icalendar-searcher
- python314Packages.mergecal
- python314Packages.recurring-ical-events
- python314Packages.x-wr-timezone
- tandoor-recipes
- timeline
- todoman
- topydo
- xandikos
- yokadi
