From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokego: init at 0.5.2
Date: Fri, 21 Aug 2026 06:42:29 +0000
Message-ID: <554818.c5366149706@nixpkgs.nixlore.dev>
In-Reply-To: <554818@nixpkgs.nixlore.dev>
References: <554818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554818#issuecomment-5366149706
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it looks like the --version arg doesn't work properly (I just get a blank output)
   

 same here, ig that's as upstream problem

> when you run nix-shell -A pokego, do you get an error?
    

 yes i do, maybe because of this: https://github.com/NixOS/nix/issues/9204
