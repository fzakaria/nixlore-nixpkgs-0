From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] audacity: add johnrichardrinehart as maintainer
Date: Mon, 07 Sep 2026 21:03:30 +0000
Message-ID: <561032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561032
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
Add myself (`johnrichardrinehart`) as a maintainer of `audacity`, alongside `veprbl` and `wegank`. My maintainer entry already exists.

This follows my work on the Audacity 4.0.0 update in #559623. This PR changes only `audacity.meta.maintainers`; it does not modify `audacity_3` or package build behavior.

## Verification
- Evaluated `audacity.meta.maintainers` and confirmed all three GitHub handles.
- `nixfmt --check` passed.

AI assistance was used to prepare and verify this metadata change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561032
base-commit: 1a4ab8ab231e872ae39476a3811f7991a926181e
