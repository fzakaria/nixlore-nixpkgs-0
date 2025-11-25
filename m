From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-aliases: cleanups and keep-sorted
Date: Tue, 25 Nov 2025 19:33:40 +0000
Message-ID: <455798.r3506534127@nixpkgs.nixlore.dev>
In-Reply-To: <455798@nixpkgs.nixlore.dev>
References: <455798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455798#pullrequestreview-3506534127
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't think we necessarily *need* keep-sorted for such a small list, but it also doesn't hurt. It's already there now - and this removes some old throws, which makes sense to me.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
