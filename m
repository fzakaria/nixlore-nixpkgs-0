From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: remove unneeded buildWithGit override for elisp packages
Date: Sun, 02 Aug 2026 05:25:47 +0000
Message-ID: <548095.r4837339988@nixpkgs.nixlore.dev>
In-Reply-To: <548095@nixpkgs.nixlore.dev>
References: <548095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548095#pullrequestreview-4837339988
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice cleanup!

LGTM.
Not tested, but logic seems sound.

I’d appreciate some clarification of why is `buildWithGit` is not needed (or why it was needed before), if you can muster that. TIA!

Reviewed-by: panchoh <panchoh@users.noreply.github.com>
