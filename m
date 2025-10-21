From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CI: request reviews from maintainers of NixOS modules when changed
Date: Tue, 21 Oct 2025 23:04:02 +0000
Message-ID: <454385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454385
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today, when a NixOS module is changed, the maintainers are not pinged.

Example is #454351

Next steps:
- [ ] If a NixOS module is changed, evaluate its `meta.maintainers` field and add those people to the review.

cc @wolfgangwalther

---
GitHub: https://github.com/NixOS/nixpkgs/issues/454385
