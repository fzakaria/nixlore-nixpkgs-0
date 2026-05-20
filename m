From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xdis: 6.1.8 -> 6.3.0
Date: Wed, 20 May 2026 09:00:14 +0000
Message-ID: <520088.c4496485676@nixpkgs.nixlore.dev>
In-Reply-To: <520088@nixpkgs.nixlore.dev>
References: <520088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520088#issuecomment-4496485676
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the current `staging-next` this would fail again with
```
TypeError: 3.13.13 is not a Python version I know about
```
as the default was updated from 3.13.12 🤦🏽
