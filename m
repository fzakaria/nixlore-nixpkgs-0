From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blosc c-blosc2 before 3.5.0 Divide-by-Zero via blosc2_schunk_get_slice_buffer()
Date: Sat, 07 Nov 2026 12:12:15 +0000
Message-ID: <584410.c6706780533@nixpkgs.nixlore.dev>
In-Reply-To: <584410@nixpkgs.nixlore.dev>
References: <584410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584410#issuecomment-6706780533
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Luckily it's only a DoS, because I don't think a backport is very likely.
