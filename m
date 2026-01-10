From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Sat, 10 Jan 2026 22:38:37 +0000
Message-ID: <449939.c3733636440@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3733636440
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@statusfailed You say, 6.12 doesn't work for you with 25.11 or unstable? That would be a new symptom, so far issues started at kernel 6.17. 

I keep updating my nixos on unstable with kernel pinned to 6.12, getting the latest patches for that line. Everything is great, no other issues. 

I'll try building a custom 6.18 kernel without the nixos optimized parameters... Can't be that complicated.
