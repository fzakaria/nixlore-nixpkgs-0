From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lux-cli: 0.25.1 -> 0.25.2
Date: Mon, 09 Feb 2026 21:15:43 +0000
Message-ID: <488556.c3873905956@nixpkgs.nixlore.dev>
In-Reply-To: <488556@nixpkgs.nixlore.dev>
References: <488556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488556#issuecomment-3873905956
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I was able to build `lux-cli` on `x86_64-darwin` from `master`.
> > 
> > 
> > After or before this PR was merged?
> 
> Just now, version 0.25.2. So after this PR was merged.

You responded before I could edit my comment :sweat_smile: 

lux-cli seems to be building fine. IIRC, it was just `lua*Packages.lux-lua` that was failing on `x86_64-darwin` (but the nixpkgs-review comment appears to be gone).
