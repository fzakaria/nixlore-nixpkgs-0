From: "SJ-Fang23" <SJ-Fang23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpsoffice-cn: Cannot connect to Internet properly
Date: Thu, 18 Dec 2025 12:32:09 +0000
Message-ID: <471899.c3670064639@nixpkgs.nixlore.dev>
In-Reply-To: <471899@nixpkgs.nixlore.dev>
References: <471899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471899#issuecomment-3670064639
X-GitHub-Login: SJ-Fang23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi thank you for answering! Unfortunately the issue is still there. It may just be some quirks of my distro (It is a OS-Tree based non-mutable system like SteamOS does, I think that's probably the reason why steam-run is working). I do suspect that there are some hidden system dependencies or impurities that the wpsoffice-cn package didn't pick up though, I'll look at the raw deb package of WPS and see whether there are interesting information. Too bad that wps doesn't have proper logs for user to inspect :(
