From: "nikhilmaddirala" <nikhilmaddirala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openclaw: 2026.6.1 -> 2026.6.5
Date: Thu, 11 Jun 2026 11:34:42 +0000
Message-ID: <530705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530705
X-GitHub-Login: nikhilmaddirala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update OpenClaw from 2026.6.1 to 2026.6.5.

Adding myself as a maintainer, because I've contributed to this package in the past and intend to continue contributing to it.

## Things done

- Built on platform:
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] Ran nixpkgs-review on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
  - [x] aarch64-darwin
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Verified locally:
  - `./result/bin/openclaw --version`
  - `git diff --check`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/530705
base-commit: 8837df679f5e015f7ddd924e89b45a217fd34723
