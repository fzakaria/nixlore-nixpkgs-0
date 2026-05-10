From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add to lib a helper function for composing / chaining overlays
Date: Sun, 10 May 2026 10:40:44 +0000
Message-ID: <516604.c4415080382@nixpkgs.nixlore.dev>
In-Reply-To: <516604@nixpkgs.nixlore.dev>
References: <516604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516604#issuecomment-4415080382
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this issue when I started out. I think this could be improved by placing more references to the functions in the guides that mention usage of overlays. 

Secondly we could think about renaming extensions functions to overlay- terminology to unify the wording. I kinda like the term extension, but unifying would probably be a clarity win.
