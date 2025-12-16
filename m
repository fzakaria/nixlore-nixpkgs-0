From: "Sinjin2300" <Sinjin2300@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] bincrypter: init at v1.3
Date: Tue, 16 Dec 2025 02:20:58 +0000
Message-ID: <471222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471222
X-GitHub-Login: Sinjin2300
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bincrypter init at v1.3
bincrypter is a tool made to obfuscate ELFs and scripts.
[https://github.com/hackerschoice/bincrypter](https://github.com/hackerschoice/bincrypter)

## Things done


- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/471222
base-commit: e40ac75fc78ce355da33c545198c30dc5fccc9eb
