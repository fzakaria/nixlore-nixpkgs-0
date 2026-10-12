From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtksourceview: Prevents timeout of gtksourceview build when resources are contested
Date: Mon, 12 Oct 2026 21:00:35 +0000
Message-ID: <573199.r5495897735@nixpkgs.nixlore.dev>
In-Reply-To: <573199@nixpkgs.nixlore.dev>
References: <573199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573199#pullrequestreview-5495897735
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that both of `gtksourceview{4,5}` build on `x86_64-linux`
- Verified that the CA hashes of both packages stay the same on `x86_64-linux`

Thanks for the fix!

Reviewed-by: thunze <thunze@users.noreply.github.com>
