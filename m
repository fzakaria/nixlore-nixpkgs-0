From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] actual-client: bump electron to v42
Date: Sun, 23 Aug 2026 15:27:25 +0000
Message-ID: <555167.c5386784324@nixpkgs.nixlore.dev>
In-Reply-To: <555167@nixpkgs.nixlore.dev>
References: <555167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555167#issuecomment-5386784324
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the upstream PR is merged so should we wait until the next release is cut? Should be start of september?
> 
> Otherwise LGTM.

The package will be marked as broken in 6 days, and upstream will make the next release, who knows when. I'd rather bump the Electron version now and then update it once upstream makes a new release 

P.S. `actual-client` has not been backported to stable, so backporting is unnecessary
