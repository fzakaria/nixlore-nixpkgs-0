From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] macvim: 181 -> 182
Date: Wed, 29 Oct 2025 08:25:34 +0000
Message-ID: <455760.c3460337237@nixpkgs.nixlore.dev>
In-Reply-To: <455760@nixpkgs.nixlore.dev>
References: <455760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455760#issuecomment-3460337237
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like removing both the `-DMACOS_X_DARWIN` patch and the `#include "auto/osdef.h"` patch works fine so I'll do that.
