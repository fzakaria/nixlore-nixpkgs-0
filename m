From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "{ci,workflows}: allow multiple blocking reviews"
Date: Sun, 03 May 2026 17:21:54 +0000
Message-ID: <516160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516160
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#515922

App token creation fails: https://github.com/NixOS/nixpkgs/actions/runs/25285610490/job/74129724198?pr=516159

---
GitHub: https://github.com/NixOS/nixpkgs/pull/516160
base-commit: 8b6a8ead920bab87581b799e9b86d1977ffcf0b7
