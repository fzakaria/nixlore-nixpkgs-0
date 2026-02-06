From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.polars: fix the mimalloc flag
Date: Fri, 06 Feb 2026 14:03:29 +0000
Message-ID: <486282.c3860662308@nixpkgs.nixlore.dev>
In-Reply-To: <486282@nixpkgs.nixlore.dev>
References: <486282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486282#issuecomment-3860662308
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a cursory glance, the failures seem to be unrelated to this change (most of them are due to a hash mismatch in netutils).
