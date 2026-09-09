From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open5GS NRF context.c ogs_sbi_nf_service_add denial of service
Date: Wed, 09 Sep 2026 21:31:02 +0000
Message-ID: <521486.c5609025127@nixpkgs.nixlore.dev>
In-Reply-To: <521486@nixpkgs.nixlore.dev>
References: <521486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521486#issuecomment-5609025127
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream report open5gs/open5gs#4465, #4466 was fixed by 819db11a08 which is in v2.8.0, and both nixos-unstable and nixos-26.05 are on 2.8.0 now, so closing this. reopen if i've missed something
