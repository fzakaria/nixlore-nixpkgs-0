From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kiesel: init (try 2)
Date: Wed, 20 Aug 2025 17:58:07 +0000
Message-ID: <435324.c3207497425@nixpkgs.nixlore.dev>
In-Reply-To: <435324@nixpkgs.nixlore.dev>
References: <435324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435324#issuecomment-3207497425
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In any case - in this PR it seems fine, so nothing to worry about :)

That is... almost, I'd say. You still have two commits that appear to be not yours. You probably touched them accidentally in the rebase. You can just drop them via interactive rebase and only keep your kiesel init commit.
