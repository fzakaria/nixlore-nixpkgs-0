From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] process-compose: use finalAttrs pattern instead of rec
Date: Wed, 24 Sep 2025 08:58:07 +0000
Message-ID: <445747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445747
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...to refer to version

this makes it possible to correctly override version everywhere it is used

---
GitHub: https://github.com/NixOS/nixpkgs/pull/445747
base-commit: 5270bf49480153b111da30d86b1c1b2414fb00b3
