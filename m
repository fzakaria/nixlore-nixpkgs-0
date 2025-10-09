From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-groups: move home directory creation to systemd-tmpfiles
Date: Thu, 09 Oct 2025 16:59:15 +0000
Message-ID: <449251.c3386732987@nixpkgs.nixlore.dev>
In-Reply-To: <449251@nixpkgs.nixlore.dev>
References: <449251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449251#issuecomment-3386732987
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please retarget to staging-nixos since this causes a rebuild of all nixos tests. Everything in there will usually be merged with the next kernel update, i.e. ~weekly.
> 
> See also https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-rebuilding-all-nixos-tests

It is already targeting `staging-nixos`
