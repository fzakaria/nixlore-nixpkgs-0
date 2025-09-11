From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: pkgs.vimPlugins.YouCompleteMe
Date: Thu, 11 Sep 2025 00:47:32 +0000
Message-ID: <429485.c3276995481@nixpkgs.nixlore.dev>
In-Reply-To: <429485@nixpkgs.nixlore.dev>
References: <429485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429485#issuecomment-3276995481
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue remains of Vim plugin not being able to build its own version of `ycmd` but, for now, is fine to close this because PR [ycmd: unstable-2023-11-06 -> unstable-2025-06-16](https://github.com/NixOS/nixpkgs/pull/430772) was merged which allows YouCompleteMe to function.
