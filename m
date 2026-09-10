From: "stamnostomp" <stamnostomp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] proton-vpn: 4.16.5 -> 4.18.1, proton-vpn-api-core: 5.2.5 -> 5.5.11, proton-vpn-daemon: 0.13.6 -> 0.13.8, proton-core: 0.7.0 -> 0.7.4
Date: Thu, 10 Sep 2026 19:41:48 +0000
Message-ID: <561983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561983
X-GitHub-Login: stamnostomp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs :
- https://github.com/ProtonVPN/python-proton-core/blob/stable/versions.yml
- https://github.com/ProtonVPN/python-proton-vpn-api-core/blob/stable/versions.yml
- https://github.com/ProtonVPN/python-proton-vpn-daemon/blob/stable/versions.yml
- https://github.com/ProtonVPN/proton-vpn-gtk-app/blob/stable/versions.yml

## Things done

Built on platform
- [x] x86_64-linux
- [x] aarch64-linux
- [ ] aarch64-darwin

Tested, as applicable:
- [ ] NixOS tests in `nixos/tests`.
- [x] Package tests at `passthru.tests`.
- [ ] Tests in `lib/tests` or `pkgs/test` for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.

Nixpkgs Release Notes
- [ ] Package update: when the change is major or breaking.

NixOS Release Notes
- [ ] Module addition: when adding a new NixOS module.
- [ ] Module update: when the change is significant.

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561983
base-commit: bd9326274b99a087d554057e76312fe93be8bfbb
