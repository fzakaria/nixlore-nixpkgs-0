From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open5GS NRF client.c ogs_sbi_client_add denial of service
Date: Wed, 09 Sep 2026 21:30:29 +0000
Message-ID: <521484.c5609019330@nixpkgs.nixlore.dev>
In-Reply-To: <521484@nixpkgs.nixlore.dev>
References: <521484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521484#issuecomment-5609019330
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream report open5gs/open5gs#4464 was fixed by e71ef41e9f which is in v2.8.0, and both nixos-unstable and nixos-26.05 are on 2.8.0 now, so closing this. reopen if i've missed something
