From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: 2.14.3 -> 2.15.0, adopt
Date: Thu, 05 Nov 2026 12:29:18 +0000
Message-ID: <583279.r5784915710@nixpkgs.nixlore.dev>
In-Reply-To: <583279@nixpkgs.nixlore.dev>
References: <583279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583279#pullrequestreview-5784915710
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems fine to me. changelog looks reasonable, built `freetype` on all three major platforms and `freetype.tests` on x86_64-linux. the upstream diff is too large to be comprehensible to me, but i don't see anything indicating we need packaging changes.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
