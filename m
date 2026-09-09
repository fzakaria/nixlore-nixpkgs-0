From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open5GS delete Endpoint sm-sm.c pcf_npcf_smpolicycontrol_handle_delete denial of service
Date: Wed, 09 Sep 2026 20:23:12 +0000
Message-ID: <519098.c5608204477@nixpkgs.nixlore.dev>
In-Reply-To: <519098@nixpkgs.nixlore.dev>
References: <519098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519098#issuecomment-5608204477
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream report open5gs/open5gs#4440 was fixed by d0341627d5 which is in v2.8.0, and both nixos-unstable and nixos-26.05 are on 2.8.0 now, so closing this. reopen if i've missed something
