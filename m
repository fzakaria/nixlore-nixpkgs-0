From: "mfukuba" <mfukuba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ruby_4_0: 4.0.5 -> 4.0.6
Date: Tue, 14 Jul 2026 06:53:28 +0000
Message-ID: <541715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541715
X-GitHub-Login: mfukuba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Ruby 4.0 to 4.0.6.

Release notes: https://github.com/ruby/ruby/releases/tag/v4.0.6

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests
  - [ ] Package tests
  - [ ] lib/tests
- [ ] Ran `nixpkgs-review`
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits CONTRIBUTING.md and relevant READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/541715
base-commit: 0ab1e092aa212deb38a0deb8749dfb77acdd5218
