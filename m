From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsettings-desktop-schemas: enable structuredAttrs, use finalAttrs
Date: Sun, 22 Nov 2026 00:40:29 +0000
Message-ID: <591077.r6009210645@nixpkgs.nixlore.dev>
In-Reply-To: <591077@nixpkgs.nixlore.dev>
References: <591077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591077#pullrequestreview-6009210645
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- After rebasing on the merge base between `master` and `staging` (03650728e5a43b8b7ddac4cdc521fa3bf191b6a8 at the time of writing):
  - Verified that the package builds on all 3 major platforms
  - Verified that the CA hashes don't change on `x86_64-linux`

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
