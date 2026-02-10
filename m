From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SiYuan has Arbitrary File Write via /api/file/copyFile leading to RCE
Date: Tue, 10 Feb 2026 11:48:28 +0000
Message-ID: <487280.c3877113232@nixpkgs.nixlore.dev>
In-Reply-To: <487280@nixpkgs.nixlore.dev>
References: <487280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487280#issuecomment-3877113232
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for elaborating.

Offtopic:
Even with Docker, allowing user to upload files to arbitrary folder would likely make it vulnerable to cryptocurrency miner installation attacks, extracting other user's data or something like that though?

Maybe it’s fine if SiYuan is only meant for trusted users
