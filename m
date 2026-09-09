From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open5GS NRF context.c ogs_sbi_nf_instance_set_id denial of service
Date: Wed, 09 Sep 2026 21:38:01 +0000
Message-ID: <521489.c5609099458@nixpkgs.nixlore.dev>
In-Reply-To: <521489@nixpkgs.nixlore.dev>
References: <521489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521489#issuecomment-5609099458
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream report open5gs/open5gs#4462 was fixed by 1315b21636 which is in v2.8.0, and both nixos-unstable and nixos-26.05 are on 2.8.0 now, so closing this. reopen if i've missed something
