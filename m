From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.angr: 9.2.193 -> 9.2.197
Date: Thu, 20 Aug 2026 18:42:26 +0000
Message-ID: <487341.c5360207007@nixpkgs.nixlore.dev>
In-Reply-To: <487341@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341#issuecomment-5360207007
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1) I strongly suspect the previous comment is in violation of the nixpkgs AI/automation policy. Please review it and disclose whether language models were used to generate the text of the comment. If it was fully human-authored, I apologize profusely, but if it's not, I will warn you that my patience for shepherding bots is next-to-none. If I wanted to collaborate with a bot, I would do it myself.

2) I am maintaining some out-of-tree nix packaging for angr [here](https://github.com/angr/angr-dev/blob/master/nix/overlay.nix). It's a little jank and angr is rapidly evolving, for better of for worse, so there's a lot of breakage, but I am using it for active research rn (though I am lagging a few releases behind the master branch). Might be able to consult it for packaging advice.
