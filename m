From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open5GS NRF conv.c ogs_sbi_discovery_option_parse_plmn_list denial of service
Date: Wed, 09 Sep 2026 21:38:07 +0000
Message-ID: <521490.c5609100547@nixpkgs.nixlore.dev>
In-Reply-To: <521490@nixpkgs.nixlore.dev>
References: <521490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521490#issuecomment-5609100547
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream report open5gs/open5gs#4458 was fixed by a51df637a which is in v2.8.0, and both nixos-unstable and nixos-26.05 are on 2.8.0 now, so closing this. reopen if i've missed something
