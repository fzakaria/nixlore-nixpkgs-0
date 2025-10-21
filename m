From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Standardize `extraArgs` vs `extraOptions` vs `options` vs `args` in NixOs modules
Date: Tue, 21 Oct 2025 14:17:48 +0000
Message-ID: <454216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454216
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently they used inconsistently and it creates confusion

extraArgs: 119 https://search.nixos.org/options?channel=unstable&query=extraArgs
extraOptions: 84 https://search.nixos.org/options?channel=unstable&query=extraOptions

---
GitHub: https://github.com/NixOS/nixpkgs/issues/454216
