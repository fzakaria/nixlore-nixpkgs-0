From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.qt6ct: KDE theming support missing
Date: Tue, 10 Feb 2026 20:57:07 +0000
Message-ID: <489021.c3880667954@nixpkgs.nixlore.dev>
In-Reply-To: <489021@nixpkgs.nixlore.dev>
References: <489021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489021#issuecomment-3880667954
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. Well, we did switch back to the actual upstream along the way. Not sure if we should just apply a patch for this here in nixpkgs, as it hasn't been merged upstream yet. Generally we should refrain from applying patches for additional features.
