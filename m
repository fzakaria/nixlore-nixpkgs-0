From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: dependencies issue
Date: Thu, 11 Sep 2025 19:28:46 +0000
Message-ID: <442115.c3282358346@nixpkgs.nixlore.dev>
In-Reply-To: <442115@nixpkgs.nixlore.dev>
References: <442115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442115#issuecomment-3282358346
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yt-dlp requires packages such as ffmpeg, atomicparsley and mutagen to work correctly

Unless I'm missing something `ffmpeg`, `atomicparsley` and `mutagen` are already provided by default no?

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/yt/yt-dlp/package.nix
