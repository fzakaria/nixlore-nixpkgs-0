From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libdevil: drop
Date: Wed, 17 Sep 2025 18:28:33 +0000
Message-ID: <443479.c3304120675@nixpkgs.nixlore.dev>
In-Reply-To: <443479@nixpkgs.nixlore.dev>
References: <443479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443479#issuecomment-3304120675
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I did not realize that! That is very useful to know. I think the previous time I ran into issues with this it was something like a special case around `opencv3` which I guess behaved differently.

FWIW, I didn’t do it as a manual edit – it’s the exact output of the HEAD commit of my PR. (I based it on the commit that was pinned at the time I opened the PR, so that it made no other changes.)
