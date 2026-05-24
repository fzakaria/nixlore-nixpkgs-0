From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: 2025.12.6 -> 2026.5.3
Date: Sun, 24 May 2026 17:24:52 +0000
Message-ID: <523484.r4353158820@nixpkgs.nixlore.dev>
In-Reply-To: <523484@nixpkgs.nixlore.dev>
References: <523484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523484#pullrequestreview-4353158820
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's first update to 2025.12.5 in https://github.com/NixOS/nixpkgs/pull/523691 because that fixes [CVE-2026-40165](https://github.com/goauthentik/authentik/security/advisories/GHSA-9wj8-xv4r-qwrp) and is backportable.
