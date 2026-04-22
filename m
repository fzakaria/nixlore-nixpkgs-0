From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdudaemon: init at 1.1.1
Date: Wed, 22 Apr 2026 07:52:11 +0000
Message-ID: <499230.r4152905786@nixpkgs.nixlore.dev>
In-Reply-To: <499230@nixpkgs.nixlore.dev>
References: <499230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499230#pullrequestreview-4152905786
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And just a minor thing i noticed with the commit message (i really don't want to be the person pointing that out, but here we go ... :see_no_evil:):

The commit introducing the module should typically follow the following commit message convention:

https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md#commit-conventions

So something along the lines of

```
nixos/pdudaemon: init module
```
