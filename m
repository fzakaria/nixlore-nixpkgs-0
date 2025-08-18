From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ISSUE_TEMPLATE: add the package request stub
Date: Mon, 18 Aug 2025 07:15:29 +0000
Message-ID: <434609.rc2281500718@nixpkgs.nixlore.dev>
In-Reply-To: <434609.patch.f2bb8a4dfbce@nixpkgs.nixlore.dev>
References: <434609@nixpkgs.nixlore.dev> <434609.patch.f2bb8a4dfbce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434609#discussion_r2281500718
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/10_package_request.yml b/.github/ISSUE_TEMPLATE/10_package_request.yml
> @@ -0,0 +1,31 @@
> [...]
> +
> +        ---
> +  - type: "checkboxes"
> +    id: "ignored"
> +    attributes:
> +      label: "Again, we no longer use package requests to package new software. Please open a pull request instead."
> +      options:
> +        - label: "I didn't read any of that."

hrhr :D
