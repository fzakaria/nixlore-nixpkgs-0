From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomad: Switch alias nomad_1_10 -> nomad_1_11
Date: Fri, 10 Apr 2026 17:50:54 +0000
Message-ID: <508632.rc3065900826@nixpkgs.nixlore.dev>
In-Reply-To: <508632.patch.3f6747c06462@nixpkgs.nixlore.dev>
References: <508632@nixpkgs.nixlore.dev> <508632.patch.3f6747c06462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508632#discussion_r3065900826
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -143,6 +143,8 @@
>  
>  - `n8n` has been updated to version 2. You can find the breaking changes here: https://docs.n8n.io/2-0-breaking-changes/.
>  
> +- `consul` has been updated to v1.11. Refer to the [release note](https://developer.hashicorp.com/nomad/docs/release-notes/nomad/v1-11-x) for more details. Once a new Nomad version has started and upgraded it's data directory, it generally cannot be downgraded to the previous version.

could you update this to nomad?
