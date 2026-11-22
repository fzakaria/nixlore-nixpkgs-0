From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmap: update license from gpl2 to npsl
Date: Sun, 22 Nov 2026 10:02:24 +0000
Message-ID: <584828.r6011609659@nixpkgs.nixlore.dev>
In-Reply-To: <584828@nixpkgs.nixlore.dev>
References: <584828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584828#pullrequestreview-6011609659
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting an unfree license is the right move here imo, but I wonder if we should set `redistributable = true` (meaning, it is allowed to redistribute the build output of that package, AIUI).
