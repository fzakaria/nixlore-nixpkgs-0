From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] mastodon: 4.5.7 -> 4.5.8
Date: Tue, 24 Mar 2026 19:54:24 +0000
Message-ID: <503127.r4001912167@nixpkgs.nixlore.dev>
In-Reply-To: <503127@nixpkgs.nixlore.dev>
References: <503127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503127#pullrequestreview-4001912167
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503127 -p nixosTests.mastodon`
Commit: [`13e4b7b793982c4e2b3f3ebc758922511bcc9857`](https://github.com/NixOS/nixpkgs/commit/13e4b7b793982c4e2b3f3ebc758922511bcc9857) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13e4b7b793982c4e2b3f3ebc758922511bcc9857..pull/503127/head))
Merge: [`4c02a08a4707f2d92db27bde80927a1705a428de`](https://github.com/NixOS/nixpkgs/commit/4c02a08a4707f2d92db27bde80927a1705a428de)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/23508405921

---
### `x86_64-linux`

  :white_check_mark: 2 tests built:

- nixosTests.mastodon.remote-databases
- nixosTests.mastodon.standard

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- nixosTests.mastodon.remote-databases
- nixosTests.mastodon.standard

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
