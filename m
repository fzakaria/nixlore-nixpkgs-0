From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Mon, 08 Sep 2025 02:29:49 +0000
Message-ID: <427615.c3264367743@nixpkgs.nixlore.dev>
In-Reply-To: <427615@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#issuecomment-3264367743
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~:warning: Some-when between first opening this PR and Git ref `d0fc30899600b9b3466ddb260fd83deb486c32f1` from `nixos-unstable` there now seems to be a an issue with `dict` or `dictd` reporting;~~

> `gcide is not a valid database, use -D for a list`

Edit: never mind, I had to update my usage scripts to be `dict-gcide` :facepalm:
