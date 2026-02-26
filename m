From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] various: migrate fetchPnpmDeps from fetcherVersion = 1 to fetcherVersion = 3 (part 2)
Date: Thu, 26 Feb 2026 19:06:10 +0000
Message-ID: <494400.c3968618563@nixpkgs.nixlore.dev>
In-Reply-To: <494400@nixpkgs.nixlore.dev>
References: <494400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494400#issuecomment-3968618563
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494400`
Commit: [`94af6f0fd6456f08bdbeae2c3cedd313d474ad9b`](https://github.com/NixOS/nixpkgs/commit/94af6f0fd6456f08bdbeae2c3cedd313d474ad9b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/94af6f0fd6456f08bdbeae2c3cedd313d474ad9b..pull/494400/head))
Merge: [`9e6c2779577e15fc6a4da669473cabd37c9dfc2b`](https://github.com/NixOS/nixpkgs/commit/9e6c2779577e15fc6a4da669473cabd37c9dfc2b)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/22453304466

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- modrinth-app
- modrinth-app-unwrapped

  :white_check_mark: 15 packages built:

- firezone-gui-client
- firezone-server (firezone-server-domain)
- firezone-server-api
- firezone-server-web
- folo
- gale
- goaway
- goofcord
- homebox
- it-tools
- jellyseerr
- legcord
- memos
- metacubexd
- moonfire-nvr
