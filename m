From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: prepare_slab_obj_exts_hook, bio-200: Failed to create slab extension vector!
Date: Wed, 17 Dec 2025 21:45:24 +0000
Message-ID: <470228.c3667331381@nixpkgs.nixlore.dev>
In-Reply-To: <470228@nixpkgs.nixlore.dev>
References: <470228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470228#issuecomment-3667331381
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Use ext4

fwiw, I do question that this is a sufficient reproducer (in the end I also maintain two machines running ext4 on 6.12 and I haven't seen the warning there).

Not only technical details, but also absolute basics are missing (e.g. is this even reliably reproducible or was this a one-time event?).

This is not actionable at all right now. Please update, otherwise I'll close it in a few days.
