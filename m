From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onlyoffice: fix nginx syntax error
Date: Sat, 27 Sep 2025 13:27:51 +0000
Message-ID: <444037.c3341712528@nixpkgs.nixlore.dev>
In-Reply-To: <444037@nixpkgs.nixlore.dev>
References: <444037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444037#issuecomment-3341712528
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I definitely saw the `"attachment;" is not valid header name` error without this change, and it went away with this change.
