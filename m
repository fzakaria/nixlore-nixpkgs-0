From: "athyfr" <athyfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issue template request: Module upgrade
Date: Sat, 01 Nov 2025 22:11:17 +0000
Message-ID: <457650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457650
X-GitHub-Login: athyfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

A couple times now, in my relatively short time with NixOS, I find that an _existing_ NixOS module is missing a feature I'd like.

For example, `services.timekpr` doesn't offer any declarative configuration options, though it [should be possible to implement.](https://mjasnik.gitlab.io/timekpr-next/#additionalconfigpossibilities)

There is no issue template in the nixpkgs repository for requesting new features in modules, so I find myself confused about how I should submit the feature request.

## Solution

A new issue template is added, something like "module upgrade", or "module enhancement".

Users submitting the issues would tag the maintainers, so the maintainers can figure it out. (Or close the issue as out-of-scope, or whatever.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/457650
