From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 16.0.3 -> 16.0.4; forgejo-lts: 15.0.7 -> 15.0.8
Date: Thu, 10 Sep 2026 20:54:17 +0000
Message-ID: <561910.c5625299555@nixpkgs.nixlore.dev>
In-Reply-To: <561910@nixpkgs.nixlore.dev>
References: <561910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561910#issuecomment-5625299555
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is actually my fault as I misconfigured my nixosMachines and it was preferring the boot.binfmt host instead of the VM I'm running on an aarch64-darwin host (the vm is aarch64-linux). I can typically run these tests I just got pulled sideways into work stuff while I was trying to finish up the integration tests on the PR.
