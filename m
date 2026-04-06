From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: memory leak
Date: Mon, 06 Apr 2026 08:06:26 +0000
Message-ID: <507068.c4191050156@nixpkgs.nixlore.dev>
In-Reply-To: <507068@nixpkgs.nixlore.dev>
References: <507068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507068#issuecomment-4191050156
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't experienced this myself but I doubt it's caused by any nixpkgs-specific changes. You could try using `signal-desktop-bin` from the stable branch and see if the problem persists.
