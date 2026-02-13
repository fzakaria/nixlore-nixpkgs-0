From: "seh" <seh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-fzf: 0.34.0 -> 0.37.0
Date: Fri, 13 Feb 2026 19:16:23 +0000
Message-ID: <484815.c3898933434@nixpkgs.nixlore.dev>
In-Reply-To: <484815@nixpkgs.nixlore.dev>
References: <484815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484815#issuecomment-3898933434
X-GitHub-Login: seh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not possible—or, rather, simple—to build and install this _jj-fzf_ package at its previous version any longer, because its tests fail due to no longer being compatible with the _jujutsu_ package. 

What needs to happen next to allow us to merge this patch? We have one approval, but apparently that's still not sufficient.
