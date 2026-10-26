From: "ShellWen" <ShellWen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-color-emoji: add the new 3D emoji fonts?
Date: Mon, 26 Oct 2026 04:55:33 +0000
Message-ID: <578611.c6408554177@nixpkgs.nixlore.dev>
In-Reply-To: <578611@nixpkgs.nixlore.dev>
References: <578611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578611#issuecomment-6408554177
X-GitHub-Login: ShellWen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. well https://github.com/googlefonts/noto-emoji/blob/main/3D/fonts/Noto-3D-128.ttf is 141 MB. still large compared to 10 MB but more in line with what I'd expect. it's true though that they don't seem to have updated the scripts to generate the 3D, there are the pngs and the fonts but not the pipeline between them.

I seem to have gotten the file size wrong, but oh well, that doesn't really matter. I'd like to know whether it's acceptable to package TTF/OTF binaries directly, or if Nix requires fonts to be built from source.

AI disclosure: translated by ChatGPT, written by me
