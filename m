From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttl: fix build with system aws-lc
Date: Tue, 10 Nov 2026 15:53:18 +0000
Message-ID: <586167.r5844869902@nixpkgs.nixlore.dev>
In-Reply-To: <586167@nixpkgs.nixlore.dev>
References: <586167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586167#pullrequestreview-5844869902
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for this!

Approving and merging as it should at least fix the linux build. We'll see if the darwin builds succesds on hydra.

https://hydra.nixos.org/job/nixpkgs/unstable/ttl.aarch64-darwin

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
