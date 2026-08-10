From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: make progress meter visible
Date: Mon, 10 Aug 2026 11:50:27 +0000
Message-ID: <536450.c5239723474@nixpkgs.nixlore.dev>
In-Reply-To: <536450@nixpkgs.nixlore.dev>
References: <536450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536450#issuecomment-5239723474
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work! Tested this with actual derivations who's source is using `fetchurl` and it is large enough so that this will be significant.
