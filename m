From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] CONTRIBUTING.md: update acceptable rebuild count
Date: Tue, 02 Sep 2025 20:27:43 +0000
Message-ID: <439708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439708
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the guidance on number of rebuilds to reflect current thought on the matter.

> "Around 1000 I'd say"

@mweinelt at https://github.com/NixOS/nixpkgs/pull/433147#issuecomment-3180583081

> I think the gate should be at the 1000 mark, not 500.

@emilazy at https://github.com/NixOS/nixpkgs/issues/439634#issuecomment-3246204101

Along the way, be persnickety about using backticks for the names of branches.

-----

- [x] Fits [CONTRIBUTING.md]. Is [CONTRIBUTING.md]. ➿ 

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/439708
base-commit: 77989c404a30a928a97d801f7fe6621cf9b66e1d
