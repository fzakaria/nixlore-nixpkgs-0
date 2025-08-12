From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ammonite-3.0.2
Date: Tue, 12 Aug 2025 13:11:50 +0000
Message-ID: <426797.c3179283688@nixpkgs.nixlore.dev>
In-Reply-To: <426797@nixpkgs.nixlore.dev>
References: <426797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426797#issuecomment-3179283688
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue seem to occur after [#422427](https://github.com/NixOS/nixpkgs/pull/422427) got merged into master. Workaround when using flakes is to pin to the previous commit [b2e5044](https://github.com/NixOS/nixpkgs/commit/b2e5044b3e79793df83d01c9983c054cae5ea6ff).

Thanks! I took a look at the merge commit however I couldn't find anything related
