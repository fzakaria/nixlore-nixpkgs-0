From: "luuumine" <luuumine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wealthfolio-server: 3.7.0 -> 3.8.0
Date: Wed, 16 Sep 2026 04:30:29 +0000
Message-ID: <563701.c5692057617@nixpkgs.nixlore.dev>
In-Reply-To: <563701@nixpkgs.nixlore.dev>
References: <563701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563701#issuecomment-5692057617
X-GitHub-Login: luuumine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the pnpm hash for the frontend also needs changing. I'll make the change later today. Is there a way to automate this hash too? 

edit: The pnpm hash didn't need any change. I will maybe need to look at adding a nix-update-script later if it doesn't get updated but it not getting updated there was normal. Testing the package locally and everything works fine.

LGTM
