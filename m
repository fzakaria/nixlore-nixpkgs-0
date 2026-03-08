From: "MaddyGuthridge" <MaddyGuthridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: makemkv
Date: Sun, 08 Mar 2026 13:04:09 +0000
Message-ID: <494356.c4019015398@nixpkgs.nixlore.dev>
In-Reply-To: <494356@nixpkgs.nixlore.dev>
References: <494356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494356#issuecomment-4019015398
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iedame 
> This could potentially be related to a local network restriction. Could you try building it again while connected to a VPN to rule out any connectivity or regional issues?

Indeed, when I used a VPN with a region outside of Australia, it succeeded. Looks like everyone in the AU/NZ area is getting the error, indicating some kind of problem with the CDN. What a nightmare!
