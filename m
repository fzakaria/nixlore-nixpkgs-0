From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-desktopeditors: 9.1.0 -> 9.4.0
Date: Mon, 12 Oct 2026 23:46:03 +0000
Message-ID: <573403.c6134783857@nixpkgs.nixlore.dev>
In-Reply-To: <573403@nixpkgs.nixlore.dev>
References: <573403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573403#issuecomment-6134783857
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that OnlyOffice now has some new license controversy, adding some terms to the AGPL that are apparently in conflict with the AGPL:

https://www.theregister.com/software/2026/04/02/forking-frenzy-ensues-after-launch-of-euro-office/5221537

Not super clear what to make of that, but I think it's reasonable for us to keep the license as AGPL for now.
