From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quark-goldleaf: 1.0.0 -> 1.2.0
Date: Wed, 24 Dec 2025 07:41:45 +0000
Message-ID: <467778.c3688964421@nixpkgs.nixlore.dev>
In-Reply-To: <467778@nixpkgs.nixlore.dev>
References: <467778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467778#issuecomment-3688964421
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, checked and it still works. One last change: now that fetchpatch is not used, could you also remove it from the function args at the top?

Thanks, fixed. I also updated the version to 1.2.0, which only has some minor changes.
