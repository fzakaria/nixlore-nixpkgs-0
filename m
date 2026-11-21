From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinysparql: enable structuredAttrs
Date: Sat, 21 Nov 2026 00:50:12 +0000
Message-ID: <591074.r6001474485@nixpkgs.nixlore.dev>
In-Reply-To: <591074@nixpkgs.nixlore.dev>
References: <591074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591074#pullrequestreview-6001474485
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- After rebasing on the merge base between `master` and `staging` (0699023465d3e6cce4147a7483a57a21cdee47b2 at the time of writing):
  - Verified that the package builds on `x86_64-linux` and `aarch64-linux`
  - Verified that the CA hashes don't change on `x86_64-linux`

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
