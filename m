From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weathr: init at 1.4.0
Date: Tue, 17 Feb 2026 09:29:06 +0000
Message-ID: <489687.c3913335238@nixpkgs.nixlore.dev>
In-Reply-To: <489687@nixpkgs.nixlore.dev>
References: <489687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489687#issuecomment-3913335238
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can read the [Maintainer's Guide](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer) as well as the [Commit conventions](https://github.com/nixos/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) (preferably the entire page).

Maintainership in nixpkgs entails making available the best possible version of the package or NixOS module to everyone, and keeping it up to date to the best of your ability.

There's also tooling to help maintainers keep the package [automatically up-to-date](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates).

In this case you need to address the changes requested by Sigmanificient above, then cleanup the commits with rebase into one, and add yourself to the maintainers list (please read the document I linked above), and add your name to the package's maintainer list.
