From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "grub2,grub2_{efi,ieee1275,light,pvgrub_image,xen,xen_pvh}: migrate to by-name"
Date: Wed, 25 Mar 2026 06:50:30 +0000
Message-ID: <503273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503273
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#502332

Broke installer tests eval.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/503273
base-commit: 3ecbd259083fc18e64a71affa694ac6f099bb2f1
