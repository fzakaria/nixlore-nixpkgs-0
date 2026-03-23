From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: de-duplicate git sources by selector
Date: Mon, 23 Mar 2026 23:33:34 +0000
Message-ID: <501979.c4114391881@nixpkgs.nixlore.dev>
In-Reply-To: <501979@nixpkgs.nixlore.dev>
References: <501979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501979#issuecomment-4114391881
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The affected COSMIC packages have been patched already: #502494
> 
> AFAIK those were the only 2 packages affected.

Yeah but this issue is still worth fixing since it could happen to other packages as well.
