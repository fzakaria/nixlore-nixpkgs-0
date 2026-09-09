From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open5GS BSF context.c bsf_sess_find_by_ipv6prefix denial of service
Date: Wed, 09 Sep 2026 20:15:36 +0000
Message-ID: <515840.c5608113275@nixpkgs.nixlore.dev>
In-Reply-To: <515840@nixpkgs.nixlore.dev>
References: <515840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515840#issuecomment-5608113275
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream report open5gs/open5gs#4401 was fixed by ab6cc463ca which is in v2.8.0, and both nixos-unstable and nixos-26.05 are on 2.8.0 now, so closing this. reopen if i've missed something
