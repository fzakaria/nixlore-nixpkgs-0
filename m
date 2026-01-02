From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: fix permission denied electron build
Date: Fri, 02 Jan 2026 21:09:26 +0000
Message-ID: <476347.c3706230373@nixpkgs.nixlore.dev>
In-Reply-To: <476347@nixpkgs.nixlore.dev>
References: <476347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476347#issuecomment-3706230373
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changes LGTM. I don't think the removal of the patch in the previous PR caused this, though. The patch was removed as an almost identical patch has been upstreamed.

Seemed weird to me too, previously I could not test the build on Linux as I was away from home and I only tested it on Mac, but now after this patch it works on Linux, don't know exactly what caused it
