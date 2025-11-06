From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zbar: patch out segfault from overoptimization on darwin
Date: Thu, 06 Nov 2025 05:42:43 +0000
Message-ID: <459044.c3495179312@nixpkgs.nixlore.dev>
In-Reply-To: <459044@nixpkgs.nixlore.dev>
References: <459044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459044#issuecomment-3495179312
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the recommended approach is to vendorize patches that are not merged upstream because otherwise commits may vanish.
