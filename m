From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sdl3: fix testprocess async exec failure on aarch64
Date: Tue, 07 Jul 2026 16:42:56 +0000
Message-ID: <538641.c4906161468@nixpkgs.nixlore.dev>
In-Reply-To: <538641@nixpkgs.nixlore.dev>
References: <538641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538641#issuecomment-4906161468
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this actually tested?

Yes, and it was accepted upstream. I have a rockpro64, the patched issue came up during cross compilation work with binfmt usage on my x86 machine.

> Are you using AI to author this PR?

It is in line with the policy.
