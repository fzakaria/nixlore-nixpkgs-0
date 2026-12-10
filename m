From: "RealHypnoticOcelot" <RealHypnoticOcelot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itch: 26.13.0 -> 26.22.0
Date: Thu, 10 Dec 2026 02:26:15 +0000
Message-ID: <599879.c7572806493@nixpkgs.nixlore.dev>
In-Reply-To: <599879@nixpkgs.nixlore.dev>
References: <599879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599879#issuecomment-7572806493
X-GitHub-Login: RealHypnoticOcelot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this would require building `itch-setup` from source(maybe worth considering splitting it into its own package like `butler`)?

I'm also looking into building itch from source right now, since #365210 is stale, but no promises(I've not packaged Electron apps before).
