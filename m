From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refind: fix SetMem() calls with gnu-efi >= 3.0.18
Date: Sat, 21 Nov 2026 16:29:06 +0000
Message-ID: <588305.r6006578638@nixpkgs.nixlore.dev>
In-Reply-To: <588305@nixpkgs.nixlore.dev>
References: <588305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588305#pullrequestreview-6006578638
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Approved, but I am considering dropping the package and the module after the stable release, refind is really not maintained upstream, prompting me to look for alternatives such as https://github.com/IO-ZetZor/Visor-BootManager 

@RossComputerGuy what do you think?

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
