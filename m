From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] gitlab: 19.5.9 -> 19.5.10
Date: Thu, 10 Dec 2026 09:43:37 +0000
Message-ID: <600248.c7581819865@nixpkgs.nixlore.dev>
In-Reply-To: <600248@nixpkgs.nixlore.dev>
References: <600248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600248#issuecomment-7581819865
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600248 --additional-package nixosTests.gitlab.gitlab`
Commit: `4abe19ca429c41d94480e80bc0043641223a408c`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- gitlab
- gitlab-ee
- nixosTests.gitlab.gitlab

  ✅ 3 packages built:

- gitaly
- gitlab-pages
- gitlab-workhorse
