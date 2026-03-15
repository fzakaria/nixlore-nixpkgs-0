From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.groq: 1.0.0 -> 1.1.1
Date: Sun, 15 Mar 2026 16:25:38 +0000
Message-ID: <500036.r3950353120@nixpkgs.nixlore.dev>
In-Reply-To: <500036@nixpkgs.nixlore.dev>
References: <500036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500036#pullrequestreview-3950353120
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Magika build error is unrelated. Runtime deps check needs `onnxruntime > 1.24`, has 1.23.2.

Reviewed-by: sarahec <sarahec@users.noreply.github.com>
