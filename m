From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-npm-deps: warn about unresolved lockfile deps
Date: Mon, 16 Feb 2026 15:31:51 +0000
Message-ID: <479805.r3809263060@nixpkgs.nixlore.dev>
In-Reply-To: <479805@nixpkgs.nixlore.dev>
References: <479805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479805#pullrequestreview-3809263060
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I ran `prefetch-npm-deps.tests` and tested the warnings with https://github.com/google/clasp/blob/v3.1.3/package-lock.json

Code changes LGTM

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
