From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Replace "// optionalAttrs" with nullable attr name
Date: Thu, 07 Aug 2025 11:36:38 +0000
Message-ID: <430969.r3096682100@nixpkgs.nixlore.dev>
In-Reply-To: <430969@nixpkgs.nixlore.dev>
References: <430969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430969#pullrequestreview-3096682100
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Moving definitions to a let block is better for a separate PR, so we can independently evaluate the performance difference

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
