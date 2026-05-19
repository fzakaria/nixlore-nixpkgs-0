From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rathole: update hash
Date: Tue, 19 May 2026 22:26:35 +0000
Message-ID: <522087.c4492583924@nixpkgs.nixlore.dev>
In-Reply-To: <522087@nixpkgs.nixlore.dev>
References: <522087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522087#issuecomment-4492583924
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alternatively, we could automatically add a `invalidateFetcherByDrvHash` variant of `src` to `passthru.tests`
