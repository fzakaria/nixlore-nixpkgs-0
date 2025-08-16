From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pocket-id: fix local Postgres DB Unix socket connection
Date: Sat, 16 Aug 2025 21:11:08 +0000
Message-ID: <434321.c3193910194@nixpkgs.nixlore.dev>
In-Reply-To: <434321@nixpkgs.nixlore.dev>
References: <434321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434321#issuecomment-3193910194
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm happy to make a new test if you think it's useful to continue testing the sqlite setting

Yes, please declare a new machine for running it with postgres, we (and I think a decent percentage of other users) use the default sqlite, which would be nice to keep that coverage :)
