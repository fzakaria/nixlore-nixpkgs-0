From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {nixos/,}.tt-rss: drop
Date: Mon, 01 Dec 2025 16:05:11 +0000
Message-ID: <448401.c3597391424@nixpkgs.nixlore.dev>
In-Reply-To: <448401@nixpkgs.nixlore.dev>
References: <448401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448401#issuecomment-3597391424
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should not have been removed so hastily, @pyrox0 and @gileri  . By the time this was removed, the development was still live, and the community ended up figuring out where to migrate it, so it never went dead in the first place.

But now I (and presumably many others) are stuck in a pickle because we can't upgrade to 25.11, so have to stay on no longer supported 25.05 (hello real security issues from thousands of other packages now going stale).
