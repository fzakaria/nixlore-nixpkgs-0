From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s2n-tls: 1.7.9 -> 1.7.12
Date: Mon, 26 Oct 2026 20:23:09 +0000
Message-ID: <579159.r5658467355@nixpkgs.nixlore.dev>
In-Reply-To: <579159@nixpkgs.nixlore.dev>
References: <579159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579159#pullrequestreview-5658467355
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

built `s2n-tls` on all three major platforms, and all direct dependents (`s2n-tls.tests aws-crt-cpp aws-c-{s3,http,io,event-stream,mqtt,auth} slurm` on x86_64-linux. changelogs seem fine.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
