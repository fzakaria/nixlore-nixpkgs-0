From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] gnupg: 2.4.8 -> 2.4.9, update freepg patches
Date: Mon, 29 Dec 2025 22:27:31 +0000
Message-ID: <475065.c3697670438@nixpkgs.nixlore.dev>
In-Reply-To: <475065@nixpkgs.nixlore.dev>
References: <475065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475065#issuecomment-3697670438
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See also:
> 
> * https://gpg.fail
> * https://mastodon.catgirl.cloud/@49016/115804027966623251

Thanks,

"Item 5: Memory Corruption in ASCII-Armor Parsing" should be addressed by the `gpg.fail/memcpy` patch if I'm not mistaken.
