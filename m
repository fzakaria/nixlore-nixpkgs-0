From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bundled-common, bundlerEnv: always use `__structuredAttrs = true`
Date: Thu, 09 Jul 2026 03:31:06 +0000
Message-ID: <539805.c4921313040@nixpkgs.nixlore.dev>
In-Reply-To: <539805@nixpkgs.nixlore.dev>
References: <539805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539805#issuecomment-4921313040
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 539805 -p watson-ruby -p neovim -p metasploit -p bundler-audit -p uniscribe -p  html-proofer  -p discourse -p discourse.plugins`
Commit: [`0fe8db35da30f20c0ecd80f65cf0d75b949f92f7`](https://github.com/NixOS/nixpkgs/commit/0fe8db35da30f20c0ecd80f65cf0d75b949f92f7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0fe8db35da30f20c0ecd80f65cf0d75b949f92f7..pull/539805/head))
Merge: [`137a59376447d251b89d639d0f70b584924d9a7e`](https://github.com/NixOS/nixpkgs/commit/137a59376447d251b89d639d0f70b584924d9a7e)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/28991879111/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- discourse
:white_check_mark: 13 packages built:

- bundler-audit
- discourse.plugins.discourse-bbcode-color
- discourse.plugins.discourse-docs
- discourse.plugins.discourse-events
- discourse.plugins.discourse-ldap-auth
- discourse.plugins.discourse-prometheus
- discourse.plugins.discourse-saved-searches
- discourse.plugins.discourse-yearly-review
- html-proofer
- metasploit
- neovim
- uniscribe
- watson-ruby

---
### `aarch64-linux`
:x: 1 package failed to build:

- discourse
:white_check_mark: 13 packages built:

- bundler-audit
- discourse.plugins.discourse-bbcode-color
- discourse.plugins.discourse-docs
- discourse.plugins.discourse-events
- discourse.plugins.discourse-ldap-auth
- discourse.plugins.discourse-prometheus
- discourse.plugins.discourse-saved-searches
- discourse.plugins.discourse-yearly-review
- html-proofer
- metasploit
- neovim
- uniscribe
- watson-ruby

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 13 packages built:

- bundler-audit
- discourse.plugins.discourse-bbcode-color
- discourse.plugins.discourse-docs
- discourse.plugins.discourse-events
- discourse.plugins.discourse-ldap-auth
- discourse.plugins.discourse-prometheus
- discourse.plugins.discourse-saved-searches
- discourse.plugins.discourse-yearly-review
- html-proofer
- metasploit
- neovim
- uniscribe
- watson-ruby
