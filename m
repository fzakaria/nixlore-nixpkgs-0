From: "MarkusZoppelt" <MarkusZoppelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [26.05] ncspot: 1.3.3 -> 1.4.0
Date: Fri, 28 Aug 2026 07:48:46 +0000
Message-ID: <557284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557284
X-GitHub-Login: MarkusZoppelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #555433 to `release-26.05`.

Automated cherry-pick failed because this branch still had 1.3.3 (master had 1.3.4).

https://github.com/hrkfdn/ncspot/releases/tag/v1.4.0

Drop unused ueberzug dependency; cover art now uses viuer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/557284
base-commit: 79dd8ceb6552596595cdfb4e99b9b592bfe7f446
