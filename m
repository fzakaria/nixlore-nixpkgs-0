From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kontainer: init at 1.3.0
Date: Tue, 13 Jan 2026 13:43:26 +0000
Message-ID: <478383.c3744411670@nixpkgs.nixlore.dev>
In-Reply-To: <478383@nixpkgs.nixlore.dev>
References: <478383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478383#issuecomment-3744411670
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (tagging upstream maintainer @DenysMb)

As the second biggest Contributer of Kontainer, I also just finished creating a nixpkg and went to open a PR but then saw yours. I defenitly like this package better. Tho I also give my blessing to the nixpkg version of Kontainer as I do develop it on NixOS via a nix shell and via flatpak-builder. I specifically made the Application more portable and replaced all /bin/whatever with /usr/bin/env whatever calls so it would work under NixOS.
