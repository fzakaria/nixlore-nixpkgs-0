From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ephem: cleanup, adopt, and modernize
Date: Wed, 11 Nov 2026 02:45:18 +0000
Message-ID: <586528.c6785458231@nixpkgs.nixlore.dev>
In-Reply-To: <586528@nixpkgs.nixlore.dev>
References: <586528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586528#issuecomment-6785458231
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 586528`
Commit: [`cce2eafc3101aa42c3c0a4b7921707ddb50d02ad`](https://github.com/NixOS/nixpkgs/commit/cce2eafc3101aa42c3c0a4b7921707ddb50d02ad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cce2eafc3101aa42c3c0a4b7921707ddb50d02ad..pull/586528/head))
Merge: [`6970bd5434ec33a68cbad9d396acd49319231316`](https://github.com/NixOS/nixpkgs/commit/6970bd5434ec33a68cbad9d396acd49319231316)

Triggered by @iamanaws (78835633)
Logs: https://github.com/iamanaws/nixpkgs-review-gha/actions/runs/42947183684/attempts/1

---
### `x86_64-linux`
:fast_forward: 1 package marked as broken and skipped:

- weblate
:x: 2 packages failed to build:

- froide-govplan
- froide
:white_check_mark: 29 packages built:

- blockdiag
- actdiag
- asciidoc-full-with-plugins
- nwdiag
- python313Packages.actdiag
- python313Packages.blockdiag
- python313Packages.ephem
- python313Packages.nwdiag
- python313Packages.seqdiag
- python313Packages.sphinxcontrib-actdiag
- python313Packages.sphinxcontrib-blockdiag
- python313Packages.sphinxcontrib-nwdiag
- python313Packages.sphinxcontrib-seqdiag
- python314Packages.actdiag
- python314Packages.blockdiag
- python314Packages.django-celery-beat
- python314Packages.ephem
- python313Packages.lunarcalendar
- python314Packages.nwdiag
- python314Packages.seqdiag
- python314Packages.sphinxcontrib-actdiag
- python314Packages.sphinxcontrib-blockdiag
- python314Packages.sphinxcontrib-nwdiag
- python314Packages.sphinxcontrib-seqdiag
- seqdiag
- python314Packages.lunarcalendar
- undertime
- python313Packages.django-celery-beat
- tests.home-assistant-components.season

---
### `aarch64-linux`
:fast_forward: 1 package marked as broken and skipped:

- weblate
:x: 2 packages failed to build:

- froide-govplan
- froide
:white_check_mark: 29 packages built:

- blockdiag
- actdiag
- asciidoc-full-with-plugins
- nwdiag
- python313Packages.actdiag
- python313Packages.blockdiag
- python313Packages.ephem
- python313Packages.lunarcalendar
- python313Packages.nwdiag
- python313Packages.sphinxcontrib-actdiag
- python313Packages.seqdiag
- python313Packages.sphinxcontrib-nwdiag
- python313Packages.sphinxcontrib-seqdiag
- python314Packages.actdiag
- python314Packages.blockdiag
- python313Packages.sphinxcontrib-blockdiag
- python314Packages.ephem
- python314Packages.lunarcalendar
- python314Packages.nwdiag
- python314Packages.seqdiag
- python314Packages.sphinxcontrib-actdiag
- python314Packages.sphinxcontrib-blockdiag
- python314Packages.sphinxcontrib-nwdiag
- python314Packages.sphinxcontrib-seqdiag
- seqdiag
- python314Packages.django-celery-beat
- undertime
- python313Packages.django-celery-beat
- tests.home-assistant-components.season

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- froide-govplan
:white_check_mark: 28 packages built:

- actdiag
- asciidoc-full-with-plugins
- blockdiag
- nwdiag
- python313Packages.actdiag
- python313Packages.blockdiag
- python313Packages.django-celery-beat
- python313Packages.ephem
- python313Packages.lunarcalendar
- python313Packages.nwdiag
- python313Packages.seqdiag
- python313Packages.sphinxcontrib-actdiag
- python313Packages.sphinxcontrib-blockdiag
- python313Packages.sphinxcontrib-nwdiag
- python313Packages.sphinxcontrib-seqdiag
- python314Packages.actdiag
- python314Packages.blockdiag
- python314Packages.django-celery-beat
- python314Packages.ephem
- python314Packages.lunarcalendar
- python314Packages.nwdiag
- python314Packages.seqdiag
- python314Packages.sphinxcontrib-actdiag
- python314Packages.sphinxcontrib-blockdiag
- python314Packages.sphinxcontrib-nwdiag
- python314Packages.sphinxcontrib-seqdiag
- seqdiag
- undertime
