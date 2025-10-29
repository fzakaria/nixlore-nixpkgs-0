From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic: disable libcosmicAppHook includeSettings by default
Date: Wed, 29 Oct 2025 12:17:56 +0000
Message-ID: <456211.c3461217834@nixpkgs.nixlore.dev>
In-Reply-To: <456211@nixpkgs.nixlore.dev>
References: <456211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456211#issuecomment-3461217834
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kajusnau @HeitorAugustoLN Has a good approach in #456711 to keep the theme from settings.

Agreed, and perhaps it's for the best as we won't risk any possible regression by disabling `includeSettings` by default.

I will close this PR in favor of that one. Thanks everyone :slightly_smiling_face:
