From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ettercap through 0.8.5.1 Heap Out-of-Bounds Read in NFS mountd Dissector
Date: Sat, 21 Nov 2026 17:28:49 +0000
Message-ID: <588493.c7066512800@nixpkgs.nixlore.dev>
In-Reply-To: <588493@nixpkgs.nixlore.dev>
References: <588493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588493#issuecomment-7066512800
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed for ettercap in:
* unstable: https://github.com/NixOS/nixpkgs/pull/591149
* 26.05: https://github.com/NixOS/nixpkgs/pull/591354
