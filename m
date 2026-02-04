From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pywal16: 3.18.13 -> 3.18.14
Date: Wed, 04 Feb 2026 00:26:13 +0000
Message-ID: <485814.c3844548734@nixpkgs.nixlore.dev>
In-Reply-To: <485814@nixpkgs.nixlore.dev>
References: <485814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485814#issuecomment-3844548734
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if the Darwin builds are successful, would this be merged? 

I don't have merge access myself yet, so this will need to be finalized by a nixpkgs committer.
Since nixpkgs receives a huge volume of contributions, committers are often quite busy, and it might take a little time for them to spot this.
To help speed things up, feel free to post a link to this PR in the following places to ask for a final merge:
  * NixOS Discourse: [PR reviews thread](https://discourse.nixos.org/t/prs-ready-for-review/3032)
  * Matrix: https://matrix.to/#/%23review-requests:nixos.org

> what's the process for changes being backported to the stable branch?

Once this pr has been merged to master, bot will create a backport pr automatically if there is no conflict between it and the stable branch.

> this is my first pr on any repo ever and I am irrationally excited about the two strings I changed

Every bit helps! Thanks for bumping this up.
