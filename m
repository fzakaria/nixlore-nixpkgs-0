From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroclaw: enable channel-matrix feature by default
Date: Sun, 11 Oct 2026 07:59:30 +0000
Message-ID: <572726.r5482456648@nixpkgs.nixlore.dev>
In-Reply-To: <572726@nixpkgs.nixlore.dev>
References: <572726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572726#pullrequestreview-5482456648
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello, 

Thanks for the PR. 

I have a very minor change request to facilitate the reading of the nix file. 

Can you please move the lib.optionals block at the very end of the list ? 

Currently you inserted it in the middle of it. 

Thank you.
