From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] vector: 0.62.0 -> 0.63.0
Date: Tue, 01 Dec 2026 14:45:23 +0000
Message-ID: <596106.c7314775834@nixpkgs.nixlore.dev>
In-Reply-To: <596106@nixpkgs.nixlore.dev>
References: <596106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596106#issuecomment-7314775834
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596106 --additional-package vector.tests`
Commit: `61d0b445ac7d69fc25be1bad8048988a463c7854`

---
### `x86_64-linux`

  ✅ 6 tests built:

- vector.tests.file-sink
- vector.tests.api
- vector.tests.nginx-clickhouse
- vector.tests.journald-clickhouse
- vector.tests.caddy-clickhouse
- vector.tests.dnstap

  ✅ 1 package built:

- vector
