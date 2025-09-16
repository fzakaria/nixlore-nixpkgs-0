From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: 7.0.20 -> 7.0.27
Date: Tue, 16 Sep 2025 13:24:44 +0000
Message-ID: <434196.c3298765176@nixpkgs.nixlore.dev>
In-Reply-To: <434196@nixpkgs.nixlore.dev>
References: <434196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434196#issuecomment-3298765176
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for updating the package! I tested it on `x86_64-linux`, and everything works as expected. FYI: there's a new Mac-only release (that just introduces a liquid glass icon): https://github.com/zotero/zotero/releases/tag/7.0.25

Thank you for pointing it out! I already noticed, but thought it would not be worth it to make our packaging more complex for this new icon. We will get there with the next update anyway.

Now that I checked again, there seems to be another mac-only release that fixes a bug... Should we still keep mac and linux versions in sync?
