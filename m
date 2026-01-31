From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers: remove alois31
Date: Sat, 31 Jan 2026 19:57:35 +0000
Message-ID: <485714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485714
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is becoming increasingly clear that improvements to Nixpkgs will benefit disproportionately the weapons industry. Consequently, my semi-regular involvement in its development will come to an end (at least for now, but given how long the situation has been ongoing, realistically this is going to be more a resignation than an indefinite strike). Let me end with some dedications:

* To everyone who has already left because they realised the issue years ago. You were right, and I failed you by not listening. If we ever cross paths again, I hope we will be able to work with each other rather than against like this time, because (only) together we are strong.
* To everyone working in the weapons industry. May God bless you with the ability to put your skills to better use elsewhere. What is needed is more welfare, less warfare.
* To everyone who has worked on, is working on, and will work on the free and open-source software. Both for sharing something useful, and for offering learning opportunities by working together. Great things can be achieved when one works for all, and all work for one.
* To everyone who has been harmed, directly or indirectly, by the development of Nixpkgs, including but not limited to by my own involvement. Striving to not repeat this is imperative, but no excuse.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/485714
base-commit: c85540171256759fc2b58cf264580ad822859b10
