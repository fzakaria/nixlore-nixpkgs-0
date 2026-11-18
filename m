From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickhouse, clickhouse-lts: fix CVE-2026-116366
Date: Wed, 18 Nov 2026 19:33:33 +0000
Message-ID: <589078.r5963670861@nixpkgs.nixlore.dev>
In-Reply-To: <589078@nixpkgs.nixlore.dev>
References: <589078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589078#pullrequestreview-5963670861
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've built it on my mac, took 3h7m37s. Main binary seem to work:

https://github.com/user-attachments/assets/b5caf225-4ad4-4e70-bead-f20cbeab5801

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589078`
Commit: `db7949a8cdaa539facadeedf5a5b74a7787344e1`

---
### `aarch64-darwin`

  ✅ 2 packages built:

- clickhouse
- clickhouse-lts

Reviewed-by: Gordon01 <Gordon01@users.noreply.github.com>
