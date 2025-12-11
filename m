From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glycin: make /usr optional
Date: Thu, 11 Dec 2025 22:24:58 +0000
Message-ID: <469403.c3644047474@nixpkgs.nixlore.dev>
In-Reply-To: <469403@nixpkgs.nixlore.dev>
References: <469403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469403#issuecomment-3644047474
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@max-privatevoid 

> I'm on a mission to get rid of /bin/sh and /usr/bin/env

What is the benefit of removing `/usr` from your NixOS filesystem? I personally don't have an issue with carrying additional patches for glycin but I'd like to get the full rationale first.
