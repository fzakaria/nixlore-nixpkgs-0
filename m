From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: enable xwidgets support on Darwin
Date: Fri, 05 Sep 2025 06:00:47 +0000
Message-ID: <434941.c3257164720@nixpkgs.nixlore.dev>
In-Reply-To: <434941@nixpkgs.nixlore.dev>
References: <434941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434941#issuecomment-3257164720
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tani, I recommend coalescing the reverted commit with the original one, to make them effectively disappear.
That way, if the merge keeps all the commits, they are the commits that provide value.

In this case, though, I’m not sure if a single commit is preferred, what do you think, @jian-lin?
