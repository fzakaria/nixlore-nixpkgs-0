From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] mattermost: 10.11.9 -> 10.11.10
Date: Sat, 17 Jan 2026 11:13:48 +0000
Message-ID: <480574.r3673837504@nixpkgs.nixlore.dev>
In-Reply-To: <480574@nixpkgs.nixlore.dev>
References: <480574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480574#pullrequestreview-3673837504
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, quick tests show no issue.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480574 --additional-package mattermost.tests`
Commit: `413c75b366500cdd113c60a279ba440726fbd702`

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- mattermost
- mattermost.tests.mattermost
- mattermost.tests.mattermostWithTests
- mmctl

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
