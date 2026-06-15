From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ci/bot: opted-out reviewers are re-requested
Date: Mon, 15 Jun 2026 17:15:20 +0000
Message-ID: <532030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532030
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-ci` bot keeps re-requesting review from a user that removed their request for review.

https://github.com/user-attachments/assets/fe7af3a4-087a-425b-82e0-ddb6568bac34

Examples:
- https://github.com/NixOS/nixpkgs/pull/522975
- https://github.com/NixOS/nixpkgs/pull/526112

From the examples above: I personally don't mind being asked for a review on that part of Nixpkgs on the grounds that I've edited that file a couple of times, I just don't have anything useful to say about Darwin or cross-compilation. Prompting me back after I've declined that request is kinda annoying.

cc @NixOS/nixpkgs-ci

---
GitHub: https://github.com/NixOS/nixpkgs/issues/532030
