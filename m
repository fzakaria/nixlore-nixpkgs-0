From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open5GS NF client.c ogs_sbi_client_send_via_scp_or_sepp out-of-bounds
Date: Wed, 09 Sep 2026 20:22:07 +0000
Message-ID: <518753.c5608191482@nixpkgs.nixlore.dev>
In-Reply-To: <518753@nixpkgs.nixlore.dev>
References: <518753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518753#issuecomment-5608191482
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream report open5gs/open5gs#4491 was fixed by b299356c83 and 93b24ec216 which is in v2.8.0, and both nixos-unstable and nixos-26.05 are on 2.8.0 now, so closing this. reopen if i've missed something
