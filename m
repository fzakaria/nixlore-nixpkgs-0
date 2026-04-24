From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: use vendored doctest to fix build
Date: Fri, 24 Apr 2026 14:02:11 +0000
Message-ID: <512834.r4171051202@nixpkgs.nixlore.dev>
In-Reply-To: <512834@nixpkgs.nixlore.dev>
References: <512834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512834#pullrequestreview-4171051202
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good if it works.
But may be worth to remove system doctest from package inputs if we don't use it anymore
