From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvr: fix build on darwin
Date: Sat, 31 Jan 2026 10:52:14 +0000
Message-ID: <485432.c3828144815@nixpkgs.nixlore.dev>
In-Reply-To: <485432@nixpkgs.nixlore.dev>
References: <485432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485432#issuecomment-3828144815
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ping maintainer. how can I test the functionality of the output libraries.

Not sure. On Linux you can by starting SteamVR and some openvr application from Nixpkgs using steam-run.

I don't know if there is any application in Nixpkgs that builds on darwin though.

I also had this PR a while ago so maybe you can resurrect it to test this: https://github.com/NixOS/nixpkgs/pull/278146
