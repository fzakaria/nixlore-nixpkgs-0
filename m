From: "DADA30000" <DADA30000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add Krisp patcher
Date: Sun, 31 May 2026 18:42:20 +0000
Message-ID: <506089.c4587684977@nixpkgs.nixlore.dev>
In-Reply-To: <506089@nixpkgs.nixlore.dev>
References: <506089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506089#issuecomment-4587684977
X-GitHub-Login: DADA30000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does this go against Discord's TOS?
> 
> from the wiki [regarding patching](https://wiki.nixos.org/wiki/Discord#Python_Script_Workaround) the binary:
> 
> > **Warning:** The usage of such modifications goes against Discord's Terms of Service and Krisp's Terms of Use and can result in your Discord account being terminated and/or being banned from using Krisp's services!
> 
> if so, should this be in the official NixOS packages?
> 
> EDIT: totally missed it's off by default, my bad

even if it does, the package is unfree, and all the patching is done by the end-user, not by NixOS.
