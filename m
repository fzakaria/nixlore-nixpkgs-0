From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/rancher: merge auto deploy and configuration tests
Date: Wed, 07 Jan 2026 16:17:04 +0000
Message-ID: <476577.rc2669102738@nixpkgs.nixlore.dev>
In-Reply-To: <476577.patch.3b4472e73c9e@nixpkgs.nixlore.dev>
References: <476577@nixpkgs.nixlore.dev> <476577.patch.3b4472e73c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476577#discussion_r2669102738
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rancher/auto-deploy.nix b/nixos/tests/rancher/auto-deploy.nix
> @@ -1,4 +1,6 @@
> -# Tests whether container images are imported and auto deploying manifests work
> +# Tests whetehr container images are imported and auto deploy (manifests and charts) work.

```suggestion
# Tests whether container images are imported and auto deploy (manifests and charts) work.
```
