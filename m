From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: 0.107.80 -> 1.0.0
Date: Fri, 20 Nov 2026 19:16:36 +0000
Message-ID: <590508.c7048434478@nixpkgs.nixlore.dev>
In-Reply-To: <590508@nixpkgs.nixlore.dev>
References: <590508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590508#issuecomment-7048434478
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer not to make a fragile patch that will break whenever they update their compiler pin, when we can just follow the pin and it's fine.
