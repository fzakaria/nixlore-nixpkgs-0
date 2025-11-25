From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/29] maintainers: drop various
Date: Tue, 25 Nov 2025 18:48:10 +0000
Message-ID: <465018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465018
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping 29 maintainers who all have in common that they are not in the NixOS/nixpkgs-maintainers team and thus can't use the merge-bot, can't be requested for review properly and missing privileges to close issues/PRs. They *also* have in common to not have responded to direct mentions in PRs by either r-ryantm or other contributors for quite a while.

Dropping according to the maintainer guidelines in https://github.com/NixOS/nixpkgs/tree/master/maintainers#losing-maintainer-status.

Ping:
@zbioe @ngiger @KSJ2000 @uniquepointer @ferrine @edmundmiller @geluk @zokrezyl @catern @Math-42 @slam-bert @fadenb @DiegoLelis @doriath @masipcat @peefy @beezow @peterromfeldhk @rokk4 @dlip @vidbina @steinybot @yomaq @spitulax @cfhammill @Mounium @antonshkurenko @scalavision @obsidian-systems-maintenance

You have 1 week according to the guidelines to respond to this PR by either:
- commenting your intent to stay a maintainer, in this case please request a new invite to the nixpkgs-maintainers team as described in https://github.com/NixOS/nixpkgs/tree/master/maintainers#tools-for-maintainers
- optionally approve the PR / your approval, although this won't speed the PR overall given the number of maintainers involved

Of course, even if you miss this notification or want to return later - you are always welcome back. This is just housekeeping, to have an up2date maintainers list. Eventually.

Thank you all for all the contributions!

## Things done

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/465018
base-commit: d6ab1abf1755e87275db3af5829128c50efe5037
