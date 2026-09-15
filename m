From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcr_3: fix build on musl
Date: Tue, 15 Sep 2026 20:57:46 +0000
Message-ID: <560695.r5215672296@nixpkgs.nixlore.dev>
In-Reply-To: <560695@nixpkgs.nixlore.dev>
References: <560695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560695#pullrequestreview-5215672296
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that `pkgsMusl.gcr_3` doesn't build before the changes made in this PR and does build after the changes made in this PR on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
