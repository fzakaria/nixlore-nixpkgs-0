From: "vmlane" <vmlane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] herdr-desktop: 0.1.20 -> 0.1.21
Date: Wed, 09 Dec 2026 18:32:39 +0000
Message-ID: <599957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599957
X-GitHub-Login: vmlane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update herdr-desktop 0.1.20 -> 0.1.21.

https://github.com/herdrdev/herdr-app/releases/tag/v0.1.21

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] ~~[Package tests] at `passthru.tests`.~~ (N/A)
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] ~~Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.~~ (N/a)
- [Nixpkgs Release Notes]
  - [ ] ~~Package update: when the change is major or breaking.~~ (n/a)
- [NixOS Release Notes]
  - [ ] ~~Module addition: when adding a new NixOS module.~~ (n/a)
  - [ ] ~~Module update: when the change is significant.~~ (n/a)

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599957
base-commit: 865af1887503a92aa6714d7abcf138cf2edd0b8f
