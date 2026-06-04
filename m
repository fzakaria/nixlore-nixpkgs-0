From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport staging-26.05] systemd: 260.1 -> 260.2
Date: Thu, 04 Jun 2026 21:32:01 +0000
Message-ID: <528140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528140
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of https://github.com/NixOS/nixpkgs/pull/524791 because the automatic one failed.

The second commit from that PR (dropping an upstreamed patch) is omitted since that patch was never present on 26.05.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/528140
base-commit: 0fb5349b52e722055755ef8ac94d9279cf24904d
