From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Thu, 23 Apr 2026 20:00:01 +0000
Message-ID: <479368.c4307518609@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-4307518609
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, I feel like ensuring that older builds do not fail for an `unfree` package could be asking too much? But I do not have any experience with that other than my very recent experience with enpass on my system.

While I agree, the hytale launcher updates so often (at least right now), that this becomes less of a "could" and more of a "will".

That being said, this has absolutely turned into bikeshedding at this point. I still stand by the fact that a runtime download makes sense: If you have an outdated launcher version, it will/might not let you play either way. So that helps you exactly not at all with rolling back
