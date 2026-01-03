From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run: add missing dependency libxshmfence
Date: Sat, 03 Jan 2026 17:29:08 +0000
Message-ID: <476643.c3707223575@nixpkgs.nixlore.dev>
In-Reply-To: <476643@nixpkgs.nixlore.dev>
References: <476643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476643#issuecomment-3707223575
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just use https://nixos.org/manual/nixpkgs/stable/#sec-pkgs-appimageTools to package the appimage. There are many examples to look at in nixpkgs by searching relevant keywords. `appimage-run` can never be comprehensive, it's just a convenience program that covers _most_ usecases.
