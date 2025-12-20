From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proton-ge-bin: not being added to Steam when used with programs.steam.extraCompatPackages
Date: Sat, 20 Dec 2025 17:02:16 +0000
Message-ID: <472746.c3677960467@nixpkgs.nixlore.dev>
In-Reply-To: <472746@nixpkgs.nixlore.dev>
References: <472746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472746#issuecomment-3677960467
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works as it should on my end.

`proton-ge-bin` should be listed as "GE-Proton" in the Steam compatibility tab. Did you perhaps override `steamDisplayName` to rename it?  If not, could you give us more info on how you configured steam?
