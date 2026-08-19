From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci: Flag mass rebuilds on staging-nixos
Date: Wed, 19 Aug 2026 20:29:24 +0000
Message-ID: <553786.c5347629776@nixpkgs.nixlore.dev>
In-Reply-To: <553786@nixpkgs.nixlore.dev>
References: <553786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553786#issuecomment-5347629776
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me revisit the new stage type in the next day or two: it _did_ make sense in the first draft of this before I figured I can't cleanly fix it without significant refactoring + tests. It may be this is no longer required.
