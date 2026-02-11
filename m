From: "rwyattwalker" <rwyattwalker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elastic-agent
Date: Wed, 11 Feb 2026 01:06:01 +0000
Message-ID: <488750.rc2791006867@nixpkgs.nixlore.dev>
In-Reply-To: <488750.rc2783602239@nixpkgs.nixlore.dev>
References: <488750@nixpkgs.nixlore.dev> <488750.rc2783602239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488750#discussion_r2791006867
X-GitHub-Login: rwyattwalker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/elastic-agent.nix b/nixos/modules/services/monitoring/elastic-agent.nix
> @@ -0,0 +1,172 @@
> +# Elastic Agent NixOS module
> +#
> +# This module is for configuring Fleet Server or Fleet-managed Elastic Agent.
> +# Non fleet configurations are not currently supported but could likely be
> +# achieved through additonal customization.

Removed this section
