From: "iamkroot" <iamkroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Wed, 23 Sep 2026 06:15:08 +0000
Message-ID: <535319.rc4079568896@nixpkgs.nixlore.dev>
In-Reply-To: <535319.patch.54382a56eac8@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.patch.54382a56eac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r4079568896
X-GitHub-Login: iamkroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec/doc.md b/nixos/modules/services/security/crowdsec/doc.md
> @@ -0,0 +1,10 @@
> +# How to reset `data` and `etc` directories

This needs a heading ID - `{#sec-crowdsec-reset}`
