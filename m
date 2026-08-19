From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex-acp: 0.13.0 -> 1.10.0
Date: Wed, 19 Aug 2026 13:55:56 +0000
Message-ID: <551944.rc3813611171@nixpkgs.nixlore.dev>
In-Reply-To: <551944@nixpkgs.nixlore.dev>
References: <551944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551944#discussion_r3813611171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -149,6 +149,10 @@
> 
> +- `codex-acp` has switched to the successor implementation maintained by the [Agent Client Protocol organization](https://github.com/agentclientprotocol/codex-acp).
> +  The `codex-acp` command and stdio ACP interface remain unchanged.
> +  It also now uses the source-built `codex` package from Nixpkgs instead of the Codex binaries bundled with the upstream npm package.
> +

Is it really notable if nothing changed?
