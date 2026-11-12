From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: warn about merge commits in pull requests
Date: Thu, 12 Nov 2026 19:10:21 +0000
Message-ID: <585847.c6833320516@nixpkgs.nixlore.dev>
In-Reply-To: <585847@nixpkgs.nixlore.dev>
References: <585847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585847#issuecomment-6833320516
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdaniels5757 do you suggest to move the code but retain the behavior ("post comment but not fail"), or do you mean we should also FAIL the lint job (on check failed)?
