From: "Sim-hu" <Sim-hu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ardopc: fix broken homepage link
Date: Sun, 22 Mar 2026 11:34:09 +0000
Message-ID: <502178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502178
X-GitHub-Login: Sim-hu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The homepage URL was pointing to `https://github.com/hamarituc/ardop/ARDOPC`, which returns a 404 since there's no such path in the repository. Updated to the correct repository root URL.

Ref #60004

---
GitHub: https://github.com/NixOS/nixpkgs/pull/502178
base-commit: e1e423f183cde97926ac113d8a4de5a5042a7264
