From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libchamplain: remove libsoup 2.4 variant
Date: Sat, 30 May 2026 14:24:36 +0000
Message-ID: <525672.c4583087880@nixpkgs.nixlore.dev>
In-Reply-To: <525672@nixpkgs.nixlore.dev>
References: <525672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525672#issuecomment-4583087880
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We might want to have a period of one NixOS release where libchamplain is replaced with `throw` to urge external dependents to migrate.
> 
> On the other hand, it has long been marked insecure so perhaps it does not warrant such caution. 🤷‍♀️

Caution seems reasonable enough, I see no harm in keeping that name around. Done, thanks!
