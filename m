From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Traefik: Kubernetes Gateway crossProviderNamespaces bypass allows HTTPRoute outside the allowlist to expose internal Traefik services
Date: Wed, 09 Sep 2026 00:11:34 +0000
Message-ID: <534937.c5593718926@nixpkgs.nixlore.dev>
In-Reply-To: <534937@nixpkgs.nixlore.dev>
References: <534937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534937#issuecomment-5593718926
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is fixed in `traefik` 3.6.21 / 3.7.5 (per branch) and the latest bumps are to 3.7.12 by 6b4b0af80fa7 on master and 3.7.10 by 9d4fb54fedbe on release-26.05, both in the channels now, so closing this. reopen if i've missed something
