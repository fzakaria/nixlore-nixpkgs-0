From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Available package from 3rd party flake: HEMTT build system
Date: Sun, 14 Jun 2026 15:26:05 +0000
Message-ID: <531640.c4702188517@nixpkgs.nixlore.dev>
In-Reply-To: <531640@nixpkgs.nixlore.dev>
References: <531640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531640#issuecomment-4702188517
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a minor note, you licensed your code under [GPL 3](https://git.sr.ht/~nojusr/hemtt-flake/tree/master/item/LICENSE) so a direct contribution from another person of your code (unless done by yourself, effectively relicensing for nixpkgs) is not possible.

It is fine to read the contribution guide partially once (that is why there are links at the top for the specific information for each chunk of nixpkgs, in your case you will want to look at `pkgs`) and make a PR afterwards. There is no expectation that your first PR(s) will be perfect. A reviewer will be happy to give you feedback on it.

Regarding the size of the contribution guide, it is complex because dealing with a lot of different kinds of contributions is complex. The size of the codebase demands conventions to keep it maintainable. Feedback is always appreciated though.
