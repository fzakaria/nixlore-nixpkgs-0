From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix checkPhase with `sandbox=relaxed` on Darwin
Date: Sun, 31 Aug 2025 18:00:24 +0000
Message-ID: <425699.c3240308336@nixpkgs.nixlore.dev>
In-Reply-To: <425699@nixpkgs.nixlore.dev>
References: <425699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425699#issuecomment-3240308336
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _think_ that darwin builders on hydra.nixos.org are unsandboxed.  (I'm trying to stay away from darwin-specific stuff.)
