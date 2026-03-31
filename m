From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-acp: 0.16.1 -> 0.21.0, rename to claude-agent-acp
Date: Tue, 31 Mar 2026 13:28:00 +0000
Message-ID: <499357.rc3015918055@nixpkgs.nixlore.dev>
In-Reply-To: <499357.rc2983627716@nixpkgs.nixlore.dev>
References: <499357@nixpkgs.nixlore.dev> <499357.rc2983627716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499357#discussion_r3015918055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -78,6 +78,7 @@ mapAliases {
>    "@webassemblyjs/wast-refmt-1.11.1" = pkgs.wast-refmt; # Added 2025-11-06
>    "@withgraphite/graphite-cli" = pkgs.graphite-cli; # added 2024-01-25
>    "@yaegassy/coc-nginx" = pkgs.coc-nginx; # Added 2025-11-08
> +  "@zed-industries/claude-code-acp" = pkgs.claude-agent-acp; # Added 2026-03-12

> Why was this PR merged with this change @SuperSandro2000 ?

I feel like this is a really poisoned and toxic question. I am not a machine and sometimes things slip by and it is very human to not notice everything. @bbigras is a committer and also reviewed this and did also not notice it. I would appreciate it if we shift away from this blame culture and instead work together to improve things and help us out if others do human mistakes.
