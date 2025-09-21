From: "priyaananthasankar" <priyaananthasankar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aks-mcp-server: init at v0.0.08
Date: Sun, 21 Sep 2025 22:16:14 +0000
Message-ID: <443662.rc2366416221@nixpkgs.nixlore.dev>
In-Reply-To: <443662.rc2354447768@nixpkgs.nixlore.dev>
References: <443662@nixpkgs.nixlore.dev> <443662.rc2354447768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443662#discussion_r2366416221
X-GitHub-Login: priyaananthasankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/aks-mcp-server/package.nix b/pkgs/by-name/ak/aks-mcp-server/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +      The AKS-MCP server enables AI assistants to interact with Azure Kubernetes
> +      Service clusters through the Model Context Protocol. It translates natural
> +      language requests into AKS operations and provides cluster information,
> +      network details, and resource management capabilities.
> +    '';
> +    homepage = "https://github.com/Azure/aks-mcp";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

Done
