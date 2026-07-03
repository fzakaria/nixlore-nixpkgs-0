From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cef-binary: 147.0.10 -> 149.0.5
Date: Fri, 03 Jul 2026 20:18:59 +0000
Message-ID: <522930.r4627909638@nixpkgs.nixlore.dev>
In-Reply-To: <522930@nixpkgs.nixlore.dev>
References: <522930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522930#pullrequestreview-4627909638
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that both `cef-binary` and `graphite` build on `x86_64-linux`
- Verified basic functionality of `graphite` on `x86_64-linux`

> Anything blocking this?

Not anymore since stremio-linux-shell dropped CEF altogether.

Reviewed-by: thunze <thunze@users.noreply.github.com>
