From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] part-db: 1.14.5 -> 2.4.0
Date: Sat, 10 Jan 2026 14:03:05 +0000
Message-ID: <478418.c3732871389@nixpkgs.nixlore.dev>
In-Reply-To: <478418@nixpkgs.nixlore.dev>
References: <478418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478418#issuecomment-3732871389
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would actually be awesome if somebody with an existing DB could check if the upgrade migrations work as expected. The nixos test can only test that the current version comes up as it should, and I don't have a pre 2.0 database to check against.

I don't expect to see any issues, but a double check would be much appreciated!
