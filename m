From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs-ci: Post a comment if PR has conflicts for more than two weeks
Date: Sat, 03 Oct 2026 19:19:09 +0000
Message-ID: <569932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569932
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a label to a PR does not send an email notification, so it is common to forget about a PR even when still interested in merging it. It would be nice if the CI script notified the author when their PR has conflicts; the logic already exists to assign labels.

@NixOS/nixpkgs-ci

---
GitHub: https://github.com/NixOS/nixpkgs/issues/569932
