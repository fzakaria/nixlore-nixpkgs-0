From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] haskellPackages: stackage LTS 24.12 -> LTS 24.16
Date: Mon, 03 Nov 2025 05:41:37 +0000
Message-ID: <452254.c3478977819@nixpkgs.nixlore.dev>
In-Reply-To: <452254@nixpkgs.nixlore.dev>
References: <452254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452254#issuecomment-3478977819
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Please don’t bypass the merge queue in the future, it’s there for a reason!)

Unfortuantely, because of how things are set up, it's essentially impossible to merge haskell-updates with the merge queue, because GitHub always shows conflicts.

(that being said, it is possible to run eval locally after creating the merge commit)

I will need to wake up first and then look into the Eval failure soon-ish.

Edit: I see this was already fixed last night.
