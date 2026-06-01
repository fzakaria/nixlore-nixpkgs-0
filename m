From: "Vilsol" <Vilsol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codexbar-cli: init at 0.31.0
Date: Mon, 01 Jun 2026 10:58:25 +0000
Message-ID: <525686.c4591926939@nixpkgs.nixlore.dev>
In-Reply-To: <525686@nixpkgs.nixlore.dev>
References: <525686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525686#issuecomment-4591926939
X-GitHub-Login: Vilsol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525686`
Commit: `f6e7c4a3569596bd22123238de211abefca8529e`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- codexbar-cli

---

Also confirmed following works:
```shell
codexbar usage --source oauth --provider claude
```
