From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-25.11] knot-dns: 3.5.4 -> 3.5.5
Date: Mon, 15 Jun 2026 07:32:43 +0000
Message-ID: <531914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531914
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a manual backport of PR https://github.com/NixOS/nixpkgs/pull/531010
(failing surely because of the finalAttrs change which's happened in the meantime)
- - -
https://gitlab.nic.cz/knot/knot-dns/-/releases/v3.5.5
(cherry picked from commit 7cc6af93c1dc2b1295a6e015539b8e470b66af50)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/531914
base-commit: 59a3a73997dbe038cc98d5a6c208ee72729ba918
