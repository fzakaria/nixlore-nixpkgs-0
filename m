From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Tue, 03 Nov 2026 09:13:00 +0000
Message-ID: <524420.rc4452739664@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4452739664
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-wings.md b/nixos/modules/services/misc/pelican-wings.md
> @@ -0,0 +1,99 @@
> +# Pelican Wings {#module-pelican-wings}
> +
> +Wings is the server backend for the Pelican Panel, responsible for running the actual game servers as Docker containers.
> +The panel is required to use it (and vice versa). To set up the panel, see the docs for [](#module-pelican-panel)

```suggestion
The panel is required to use it (and vice versa). To set up the panel, see the docs for [](#module-pelican-panel).
```
nit: typo
