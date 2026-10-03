From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_4: 5.4.7 -> 5.4.9
Date: Sat, 03 Oct 2026 09:49:59 +0000
Message-ID: <569266.c5967936654@nixpkgs.nixlore.dev>
In-Reply-To: <569266@nixpkgs.nixlore.dev>
References: <569266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569266#issuecomment-5967936654
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discovered on Matrix, we will most likely need to drop lua 5.4.x before feature freeze, as it will not be supported during 26.11's lifetime.

See https://matrix.to/#/!CTCrFzsBPYmDLmrja4:0upti.me/$qTTflELeIwGCEBK6jc1z_RQ2vPJT2Iev-ZaXVBH92gQ?via=nixos.org&via=matrix.org&via=tchncs.de (from https://matrix.to/#/#dev:nixos.org)
See https://www.lua.org/versions.html#5.4
