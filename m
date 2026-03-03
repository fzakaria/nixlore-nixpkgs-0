From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] transmission_4: 4.1.0 -> 4.1.1
Date: Tue, 03 Mar 2026 13:56:58 +0000
Message-ID: <496217.c3991258811@nixpkgs.nixlore.dev>
In-Reply-To: <496217@nixpkgs.nixlore.dev>
References: <496217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496217#issuecomment-3991258811
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The warning is because of the 0b58f209302895f4174d9a3a815dbc11e8ce9369 missing patch in 25.11

But this patch is not needed if this is merged
