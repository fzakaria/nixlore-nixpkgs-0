From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swt: fix build with gcc15 and add darwin support
Date: Mon, 12 Jan 2026 11:54:31 +0000
Message-ID: <479303.c3738198550@nixpkgs.nixlore.dev>
In-Reply-To: <479303@nixpkgs.nixlore.dev>
References: <479303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479303#issuecomment-3738198550
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ipscan biglybt launch fine.

dataexplorer:
```
❯ nix run .#dataexplorer
error: unable to execute '/nix/store/zdp4y202fvmgj11vgp9a8w40q3ak353l-dataexplorer-3.9.3/bin/dataexplorer': No such file or directory

```
