From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: Patch to ensure compatibility with pandoc <3.8
Date: Thu, 01 Oct 2026 21:43:42 +0000
Message-ID: <557907.c5941274257@nixpkgs.nixlore.dev>
In-Reply-To: <557907@nixpkgs.nixlore.dev>
References: <557907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557907#issuecomment-5941274257
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ???? So do I have to resolve suggestions instead of force pushing the changes?
> 
> Now it is closed and there is no option to merge.

You would normally make the changes, amend them to relevant commits and then force push.

But you seem to have squashed the entire history of nixpkgs into one commit, which doesn't have any history in common with master, so GitHub automatically closes the PR.
