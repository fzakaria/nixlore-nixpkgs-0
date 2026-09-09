From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open5GS PCF context.c pcf_sess_set_ipv6prefix denial of service
Date: Wed, 09 Sep 2026 20:22:45 +0000
Message-ID: <519096.c5608199126@nixpkgs.nixlore.dev>
In-Reply-To: <519096@nixpkgs.nixlore.dev>
References: <519096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519096#issuecomment-5608199126
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream report open5gs/open5gs#4439 was fixed by d0341627d5 which is in v2.8.0, and both nixos-unstable and nixos-26.05 are on 2.8.0 now, so closing this. reopen if i've missed something
