From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "ci: update pinned"
Date: Sat, 04 Apr 2026 19:52:40 +0000
Message-ID: <506437.c4187652651@nixpkgs.nixlore.dev>
In-Reply-To: <506437@nixpkgs.nixlore.dev>
References: <506437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506437#issuecomment-4187652651
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's 4 checkouts, which are about 300MB each. So I guess that only explains half of the disk usage. I'll experiment debugging that further, and with using a ram disk instead of tmpfs, at a later date; I'd like to get this merged while I have time to monitor today.
