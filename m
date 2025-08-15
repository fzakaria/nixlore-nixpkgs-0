From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.xmlsec: 1.3.15 -> 1.3.16
Date: Fri, 15 Aug 2025 19:28:15 +0000
Message-ID: <433925.c3192520305@nixpkgs.nixlore.dev>
In-Reply-To: <433925@nixpkgs.nixlore.dev>
References: <433925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433925#issuecomment-3192520305
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433925`
Commit: `71bde0dfb1b3089a23472e40a44f08a46e3820a0`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_1
- netbox_4_2

  :x: 4 packages failed to build:

- froide (python313Packages.froide)
- froide.dist (python313Packages.froide.dist)
- python312Packages.froide
- python312Packages.froide.dist

  :white_check_mark: 148 packages built:

- authentik
- certbot-full
- frigate
- froide-govplan
- froide-govplan.dist
- glitchtip
- home-assistant-component-tests.onvif
- home-assistant-component-tests.totalconnect
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- lexicon (python313Packages.dns-lexicon)
- lexicon.dist (python313Packages.dns-lexicon.dist)
- mailman-web (mailmanPackages.web)
- mailman-web.dist (mailmanPackages.web.dist)
- mailmanPackages.hyperkitty
- mailmanPackages.hyperkitty.dist
- mailmanPackages.postorius
- mailmanPackages.postorius.dist
- netbox (netbox_4_3)
- odoo
- odoo.dist
- odoo16
- odoo16.dist
- odoo17
- odoo17.dist
- paperless-ngx
- paperless-ngx.dist
- peering-manager
- powerdns-admin
- pretalx
- pretalx.dist
- pretalx.static
- pretix
- pretix.dist
- python312Packages.certbot-dns-ovh
- python312Packages.certbot-dns-ovh.dist
- python312Packages.dj-rest-auth
- python312Packages.dj-rest-auth.dist
- python312Packages.django-allauth
- python312Packages.django-allauth.dist
- python312Packages.djoser
- python312Packages.djoser.dist
- python312Packages.dns-lexicon
- python312Packages.dns-lexicon.dist
- python312Packages.drf-spectacular
- python312Packages.drf-spectacular.dist
- python312Packages.drf-standardized-errors
- python312Packages.drf-standardized-errors.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.noaa-coops
- python312Packages.noaa-coops.dist
- python312Packages.onvif-zeep
- python312Packages.onvif-zeep-async
- python312Packages.onvif-zeep-async.dist
- python312Packages.onvif-zeep.dist
- python312Packages.python3-saml
- python312Packages.python3-saml.dist
- python312Packages.simple-salesforce
- python312Packages.simple-salesforce.dist
- python312Packages.social-auth-app-django
- python312Packages.social-auth-app-django.dist
- python312Packages.social-auth-core
- python312Packages.social-auth-core.dist
- python312Packages.softlayer
- python312Packages.softlayer.dist
- python312Packages.total-connect-client
- python312Packages.total-connect-client.dist
- python312Packages.xmlsec
- python312Packages.xmlsec.dist
- python312Packages.zeep
- python312Packages.zeep.dist
- python313Packages.certbot-dns-ovh
- python313Packages.certbot-dns-ovh.dist
- python313Packages.dj-rest-auth
- python313Packages.dj-rest-auth.dist
- python313Packages.django-allauth
- python313Packages.django-allauth.dist
- python313Packages.djoser
- python313Packages.djoser.dist
- python313Packages.drf-spectacular
- python313Packages.drf-spectacular.dist
- python313Packages.drf-standardized-errors
- python313Packages.drf-standardized-errors.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.noaa-coops
- python313Packages.noaa-coops.dist
- python313Packages.onvif-zeep
- python313Packages.onvif-zeep-async
- python313Packages.onvif-zeep-async.dist
- python313Packages.onvif-zeep.dist
- python313Packages.python3-saml
- python313Packages.python3-saml.dist
- python313Packages.simple-salesforce
- python313Packages.simple-salesforce.dist
- python313Packages.social-auth-app-django
- python313Packages.social-auth-app-django.dist
- python313Packages.social-auth-core
- python313Packages.social-auth-core.dist
- python313Packages.softlayer
- python313Packages.softlayer.dist
- python313Packages.total-connect-client
- python313Packages.total-connect-client.dist
- python313Packages.xmlsec
- python313Packages.xmlsec.dist
- python313Packages.zeep
- python313Packages.zeep.dist
- tandoor-recipes
- weblate
- weblate.dist
- weblate.static

---

Error logs: `x86_64-linux`

froide
<pre>checking for references to /build/ in /nix/store/r2r5dxxcqqrmim0kbz1d18a7dbl2f43k-froide-0-unstable-2025-07-01-dist...
patching script interpreter paths in /nix/store/r2r5dxxcqqrmim0kbz1d18a7dbl2f43k-froide-0-unstable-2025-07-01-dist
Rewriting #! /nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -e to #!/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
/nix/store/1shr16l4v98qqiv196r9i9pjwzrsnhd0-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?</pre>

python312Packages.froide
<pre>checking for references to /build/ in /nix/store/ww9vjrn8fy1cklg7a2y1p9hf2yjg46ii-froide-0-unstable-2025-07-01-dist...
patching script interpreter paths in /nix/store/ww9vjrn8fy1cklg7a2y1p9hf2yjg46ii-froide-0-unstable-2025-07-01-dist
Rewriting #! /nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -e to #!/nix/store/2i76abyx06asxr2k3rgsp8zx647qj38h-python3-3.12.11
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
/nix/store/1shr16l4v98qqiv196r9i9pjwzrsnhd0-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?</pre>
