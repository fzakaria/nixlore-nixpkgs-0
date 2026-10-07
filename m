From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: 2.0.0 -> 2.1.0
Date: Wed, 07 Oct 2026 11:35:34 +0000
Message-ID: <553426.c6037065218@nixpkgs.nixlore.dev>
In-Reply-To: <553426@nixpkgs.nixlore.dev>
References: <553426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553426#issuecomment-6037065218
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You ignored my comment about removing the useless `${finalAttrs.pname}`, and I even see more of them in the changelog and homepage urls. It's not because you change pname that all those change. For instance a scheme one can use is setting `pname = "himalay-patched"`to identify it's a forked version. Doesn't mean the executable or url change.
