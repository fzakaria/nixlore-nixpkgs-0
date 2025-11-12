From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monetdb: 11.53.13 -> 11.53.15
Date: Wed, 12 Nov 2025 15:34:48 +0000
Message-ID: <460363.r3454086542@nixpkgs.nixlore.dev>
In-Reply-To: <460363@nixpkgs.nixlore.dev>
References: <460363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460363#pullrequestreview-3454086542
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. 
* Hash is the same as in https://www.monetdb.org/downloads/sources/Mar2025-SP3/SHA256SUM, which is signed by the right pgp key
* Tests are succesful, except for darwin, which i can't fix because I have no darwin

Reviewed-by: StillerHarpo <StillerHarpo@users.noreply.github.com>
