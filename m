From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: use mold over ld.gold
Date: Tue, 01 Dec 2026 05:08:49 +0000
Message-ID: <595943.c7301467700@nixpkgs.nixlore.dev>
In-Reply-To: <595943@nixpkgs.nixlore.dev>
References: <595943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595943#issuecomment-7301467700
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj do you know why mold is avoided (in https://github.com/NixOS/nixpkgs/pull/484170)? If the issue is fixed, then we could just use mold instead of ld.bfd.
