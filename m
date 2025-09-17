From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add sslEcdhCurve option
Date: Wed, 17 Sep 2025 17:02:13 +0000
Message-ID: <436027.r3235416172@nixpkgs.nixlore.dev>
In-Reply-To: <436027@nixpkgs.nixlore.dev>
References: <436027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436027#pullrequestreview-3235416172
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm divided between this approach and changing the default value of `sshEcdhCurve` based on `recommendedTlsSettings`, but I think it's more or less the same, so this should be fine.

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
