From: "vancluever" <vancluever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland2: init at 1.0.1
Date: Fri, 13 Mar 2026 17:28:52 +0000
Message-ID: <497342.c4056765156@nixpkgs.nixlore.dev>
In-Reply-To: <497342@nixpkgs.nixlore.dev>
References: <497342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497342#issuecomment-4056765156
X-GitHub-Login: vancluever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Pretty sure) Nvidia moved the 1.0.1 tag, so the hash needed to be updated. Also updated the repo owner to the canonical spelling (NVIDIA fully capitalized - I wish they'd pick a lane! :wink: )

~~@ccicnce113424 FYI - you will want to update your cherry-pick~~ nevermind, looks like you had the updated hash.

PS: Just to note, the old hash was for 1893c37, but the tag is at c757f0f. So yeah either they moved the tag or I was using a cached build, in any case should be fine now.
