From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jasp-desktop: fix build by not depending on removed cran package
Date: Fri, 19 Sep 2025 07:18:17 +0000
Message-ID: <444029.c3310956121@nixpkgs.nixlore.dev>
In-Reply-To: <444029@nixpkgs.nixlore.dev>
References: <444029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444029#issuecomment-3310956121
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though this leads to a lot of builds, it doesn't lead to many rebuilds.

This is an interesting situation, I'll ask for opinions in the staging matrix channel.
