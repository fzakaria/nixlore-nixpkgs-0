From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: by-name for scopes to ease maintainer merging
Date: Sun, 10 Aug 2025 20:58:17 +0000
Message-ID: <432625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432625
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a standard way to put a package scope under by-name would be nice. I'd love to be able to merge other people's ROCm PRs as a maintainer, such as #411736

This also incentivizes rolling up not necessarily related changes into major version bumps because other maintainers can't merge my PRs like #427944

Not sure if this fits the intended use-case of by-name. Maybe I'm having an A/B issue and what I should want is a way to merge package set changes that aren't under by-name as a maintainer?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/432625
