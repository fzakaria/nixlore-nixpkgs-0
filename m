From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] telegram-desktop.unwrapped: 7.2.9 -> 7.3.1
Date: Tue, 13 Oct 2026 01:46:18 +0000
Message-ID: <573040.c6136275875@nixpkgs.nixlore.dev>
In-Reply-To: <573040@nixpkgs.nixlore.dev>
References: <573040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573040#issuecomment-6136275875
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do we want to add another conditional for this or wait for the forks to catch up?
> 
> The only thing different on older versions with 6.0 is that location picker (attach button near the message input field -> Location) and payments (`@ShopBot`, `/invoice`, check on the webview button) will display content in a separate 

Doesn't sound that bad, we can do this later as it's a wrapper only change.
