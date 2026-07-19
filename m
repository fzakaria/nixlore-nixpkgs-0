From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/devenv: init
Date: Sun, 19 Jul 2026 22:36:16 +0000
Message-ID: <543412.r4731596843@nixpkgs.nixlore.dev>
In-Reply-To: <543412@nixpkgs.nixlore.dev>
References: <543412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543412#pullrequestreview-4731596843
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not sure we need to allow disabling integrations with shells, but rather just add integration if shell is enabled. 

Either way, having it enabled for shell by default is a good thing. 

Missing nushell?

Reviewed-by: domenkozar <domenkozar@users.noreply.github.com>
