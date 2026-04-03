From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdarr-node: Missing CCExtractor
Date: Fri, 03 Apr 2026 12:40:00 +0000
Message-ID: <505669.c4183317217@nixpkgs.nixlore.dev>
In-Reply-To: <505669@nixpkgs.nixlore.dev>
References: <505669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505669#issuecomment-4183317217
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, in my main setup I'm using flakes, but this node is temp, so need to do so (this node is not in my CI pipeline and learning old things can't hurt either). Yeah I don't work much in the nix development, as of now I used one PR (with flakes) that works quite well, another one doesn't.
> 
> But anyway, thanks for this fast fix. Before I build again using your branch, I changed the values in the json file hard. Now I see: _serverIP_ works well (I don't need to change the port, but should work as well). But the _pathTranslators_ doesn't get touched. Before using your branch I also set a _priority_ (learned later this is a pro feature and removed it) but this was set correctly, even within the master.

I don't think I understand you
