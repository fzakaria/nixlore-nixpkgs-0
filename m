From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xpra - forced push tag
Date: Tue, 29 Sep 2026 10:12:02 +0000
Message-ID: <567883.c5888124237@nixpkgs.nixlore.dev>
In-Reply-To: <567883@nixpkgs.nixlore.dev>
References: <567883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567883#issuecomment-5888124237
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the upstream response of "won't fix", is there a meaningful way to handle this on the *nixpkgs* side (such as the update script resolving the tag to a commit internally)?
I'm not specifically asking for a workaround on the *nixpkgs* end of things, given that this should be pretty rare, just bringing it up in case there is machinery for this that could just be enabled.

opinion.…
Xpra has helped me a lot over the years, but arguing that a point release is "too expensive" while pushing breakage and confusion downstream, and then locking down the conversation kinda makes me wanna go for an alternative, ngl :/
