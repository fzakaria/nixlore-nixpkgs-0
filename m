From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI labelling and branch for PRs that rebuild all NixOS tests
Date: Mon, 15 Sep 2025 15:34:15 +0000
Message-ID: <437208.c3292793721@nixpkgs.nixlore.dev>
In-Reply-To: <437208@nixpkgs.nixlore.dev>
References: <437208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437208#issuecomment-3292793721
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#439255 closed this from the CI perspective. Of course the respective branch will still need to be created, including branch protection rules etc. - this will have to be done via PR to the org repo, because no matter what the name is, the branch can't be created without adding that branch protection rule first.
