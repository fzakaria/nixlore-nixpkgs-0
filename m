From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-bin: 26.2.4 -> 26.2.5
Date: Tue, 25 Aug 2026 18:07:00 +0000
Message-ID: <549952.c5414628664@nixpkgs.nixlore.dev>
In-Reply-To: <549952@nixpkgs.nixlore.dev>
References: <549952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549952#issuecomment-5414628664
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, thanks! Would you be willing to [set up an update script](https://wiki.nixos.org/wiki/Nixpkgs/Automatic_Updates)? It shouldn't take long, and would ensure automatic updates in the future.

It's already has a custom updateScript
https://github.com/NixOS/nixpkgs/blob/f1262e6b34d1c5e27747e0d22cb7574fe95f8928/pkgs/applications/office/libreoffice/darwin/default.nix#L44-L55
