From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: 6.15.0 -> 6.16.0
Date: Sun, 10 Aug 2025 09:17:16 +0000
Message-ID: <432353.r3103546946@nixpkgs.nixlore.dev>
In-Reply-To: <432353@nixpkgs.nixlore.dev>
References: <432353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432353#pullrequestreview-3103546946
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/b5b18aab9956b44b858f68fef3bae7b1f556a6d9/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x64_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*nothing new*)
- [ ] all depending packages build  (*too many*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*nothing new*)
- [x] patches that are remotely available are fetched rather than vendored  (*nothing new*)

More:

- [x] license still matches upstream
- [x] `ip addr`, `ip link`, `ip route` work as expected

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
