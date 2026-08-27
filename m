From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "huggingface: update"
Date: Thu, 27 Aug 2026 08:42:48 +0000
Message-ID: <556970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556970
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#548960

Breaks `sentence-transformers` and by extension `paperless-ngx` and others.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/556970
base-commit: c50682e2906249ca66d1b0f422327fbad444aa92
