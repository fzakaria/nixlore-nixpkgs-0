From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-update action to create package bumps
Date: Thu, 25 Jun 2026 18:23:53 +0000
Message-ID: <535351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535351
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should  we have a nix-update action that can be triggered via workflow where one can specify what to update and it makes a PR automatically? Advantage is that nix-update is quiet focused so we can also allow merging just like ryantm-r. In repo would only be runnable by committees but everyone can trigger from their own fork.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/535351
