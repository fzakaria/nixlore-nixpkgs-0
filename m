From: "nanoknot" <nanoknot2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunspellDicts.fr-*: 5.3 -> 7.7, dicollecte -> grammalecte
Date: Sun, 26 Jul 2026 04:06:06 +0000
Message-ID: <545836.patch.ba5860aaf07c@nixpkgs.nixlore.dev>
In-Reply-To: <545836@nixpkgs.nixlore.dev>
References: <545836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545836/commits/ba5860aaf07ccc83ef7ff3cd9ced8f7dc7bc8be1
X-GitHub-Login: attoknot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it fetches them from grammalecte.net instead of dicollecte.org
because the website is gone. #480639
---
[nixlore: this commit changes 53552 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/ba5860aaf07ccc83ef7ff3cd9ced8f7dc7bc8be1.patch
