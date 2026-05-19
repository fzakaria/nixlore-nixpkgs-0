From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 3.7.0-ea.2 -> 3.7.1
Date: Tue, 19 May 2026 15:07:00 +0000
Message-ID: <513508.r4320244420@nixpkgs.nixlore.dev>
In-Reply-To: <513508@nixpkgs.nixlore.dev>
References: <513508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513508#pullrequestreview-4320244420
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

changelog: https://github.com/traefik/traefik/releases/tag/v3.7.1
diff: https://github.com/traefik/traefik/compare/v3.7.0-ea.2...v3.7.1

Closes #515459
Closes #520842
Closes #515461
Closes #520846
Closes #515457
Closes #515463
Closes #504459
Closes #515458

Builds on all four major platforms. Did some small testing. Changes LGTM.

nixpkgs-review
## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513508`
Commit: [`c41c814bc1bba0b8c660cd15295df3314be5e2c5`](https://github.com/NixOS/nixpkgs/commit/c41c814bc1bba0b8c660cd15295df3314be5e2c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c41c814bc1bba0b8c660cd15295df3314be5e2c5..pull/513508/head))
Merge: [`c038c2ec9c0ff00dcb568cd55847ae4fdddc2c13`](https://github.com/NixOS/nixpkgs/commit/c038c2ec9c0ff00dcb568cd55847ae4fdddc2c13)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/26104515012

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- traefik

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- traefik

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- traefik

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- traefik

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
