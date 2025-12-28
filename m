From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/freshrss: improve + nixosTests.freshrss: improve
Date: Sun, 28 Dec 2025 20:06:46 +0000
Message-ID: <474594.c3695012218@nixpkgs.nixlore.dev>
In-Reply-To: <474594@nixpkgs.nixlore.dev>
References: <474594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474594#issuecomment-3695012218
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 474594 --additional-package nixosTests.freshrss`
Commit: `aa6673bacf2f47b6ef4fe7ad6c66ab0edaf2082b`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 6 tests built:

- nixosTests.freshrss.caddy-sqlite
- nixosTests.freshrss.extensions
- nixosTests.freshrss.http-auth
- nixosTests.freshrss.nginx-sqlite
- nixosTests.freshrss.none-auth
- nixosTests.freshrss.pgsql

  :white_check_mark: 3 packages built:

- freshrss-extensions.title-wrap
- freshrss-extensions.unsafe-auto-login
- freshrss-extensions.youtube
