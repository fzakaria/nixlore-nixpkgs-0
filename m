From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add locations.<name>.useGrpcErrorPages option
Date: Wed, 05 Aug 2026 19:59:40 +0000
Message-ID: <549553.c5196695995@nixpkgs.nixlore.dev>
In-Reply-To: <549553@nixpkgs.nixlore.dev>
References: <549553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549553#issuecomment-5196695995
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed the test to a container test after discussing with @mweinelt, as this one doesn't test anything specific to hardining/sandboxing/JIT.
