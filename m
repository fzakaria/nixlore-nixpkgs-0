From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: fetch source from git
Date: Wed, 09 Dec 2026 18:19:38 +0000
Message-ID: <599947.r6266568400@nixpkgs.nixlore.dev>
In-Reply-To: <599947@nixpkgs.nixlore.dev>
References: <599947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599947#pullrequestreview-6266568400
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Downloads [through their forge API](https://librewolf.dev/api/packages/librewolf/generic/librewolf-source/162.0-1/librewolf-162.0-1.source.tar.gz) still function without any issue. Following the thread we could also try to switch to http://dl.librewolf.net ([example](http://dl.librewolf.net/librewolf-source/162.0-1/librewolf-162.0-1.source.tar.gz)) in the future, though it's pre-patched.

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
