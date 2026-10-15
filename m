From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] programs/zsh: add zsh-ai natural language command generator
Date: Thu, 15 Oct 2026 22:21:23 +0000
Message-ID: <574117.rc4288864254@nixpkgs.nixlore.dev>
In-Reply-To: <574117.patch.08cdfdebda59@nixpkgs.nixlore.dev>
References: <574117@nixpkgs.nixlore.dev> <574117.patch.08cdfdebda59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574117#discussion_r4288864254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zsh/zsh-ai.nix b/nixos/modules/programs/zsh/zsh-ai.nix

I don't see the value in this module. I think the better decision will be to add a short snippet how to source it to meta.longDescription and link the upstream doc where people can configure the envs themselves.
