From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vncdotool: 1.2.0 -> 1.3.0
Date: Sun, 03 May 2026 07:12:58 +0000
Message-ID: <512872.r4216011369@nixpkgs.nixlore.dev>
In-Reply-To: <512872@nixpkgs.nixlore.dev>
References: <512872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512872#pullrequestreview-4216011369
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> @thunze wow thank you so much! for taking the time to explain this in such detail to me.

You're welcome! :)

- Diff LGTM
- Verified that all of `{python3{13,14}Packages.,}vncdo` build on `x86_64-linux`
- Verified that `<binary> --help` passes for all binaries of the above packages

Reviewed-by: thunze <thunze@users.noreply.github.com>
