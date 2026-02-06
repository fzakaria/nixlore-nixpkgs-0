From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "First-class GitHub team reviews"
Date: Fri, 06 Feb 2026 02:47:33 +0000
Message-ID: <487507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487507
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#456481

This seems to break the Bot workflow and step: https://github.com/NixOS/nixpkgs/actions/runs/21735690914/job/62700395870?pr=487491; https://github.com/NixOS/nixpkgs/actions/runs/21736338983/job/62702309324

---
GitHub: https://github.com/NixOS/nixpkgs/pull/487507
base-commit: ecfe7c0e570a067b3b14906f0139d38e60f5c55a
