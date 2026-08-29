From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/sd-image: Revert "use lsblk -npo PARTN to identify partition for sd-card expansion"
Date: Sat, 29 Aug 2026 17:51:23 +0000
Message-ID: <557758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557758
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts:

- #390183

See:

- https://github.com/NixOS/nixpkgs/issues/554294

---
GitHub: https://github.com/NixOS/nixpkgs/pull/557758
base-commit: f866400af477e6adb198d51b28d8cc9974ecced4
