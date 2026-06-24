From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/treefmt: enable or-identifier rule
Date: Wed, 24 Jun 2026 23:37:39 +0000
Message-ID: <534962.c4794527849@nixpkgs.nixlore.dev>
In-Reply-To: <534962@nixpkgs.nixlore.dev>
References: <534962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534962#issuecomment-4794527849
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that the linter (and Lix's parser) not complaining about `"or"` is not a mistake, because it can't be confused with the `or` operator.
