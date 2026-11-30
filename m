From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkl: enable structuredAttrs & strictDeps
Date: Mon, 30 Nov 2026 12:34:50 +0000
Message-ID: <591257.r6112255705@nixpkgs.nixlore.dev>
In-Reply-To: <591257@nixpkgs.nixlore.dev>
References: <591257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591257#pullrequestreview-6112255705
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that `lkl{,WithFirewall}` build on `x86_64-linux` and `aarch64-linux`
- Build output differences for `lkl{,WithFirewall}` look harmless on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
