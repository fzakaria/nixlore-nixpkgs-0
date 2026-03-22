From: "Sim-hu" <Sim-hu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] amtterm: fix broken homepage link
Date: Sun, 22 Mar 2026 11:34:53 +0000
Message-ID: <502180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502180
X-GitHub-Login: Sim-hu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous homepage at `https://www.kraxel.org/cgit/amtterm/` returns a 404. The package source is already fetched from the GitHub mirror at `kraxel/amtterm`, so this updates the homepage to point there instead.

Ref #60004

---
GitHub: https://github.com/NixOS/nixpkgs/pull/502180
base-commit: e1e423f183cde97926ac113d8a4de5a5042a7264
