From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharedown: switch to buildNpmPackage
Date: Sun, 22 Feb 2026 19:39:40 +0000
Message-ID: <493097.c3941589788@nixpkgs.nixlore.dev>
In-Reply-To: <493097@nixpkgs.nixlore.dev>
References: <493097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493097#issuecomment-3941589788
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Lets also add nix-update-script, now it should be supported

I usually don't add `nix-update-script`s for trivial cases like this. Is it helpful to add it here since we want to track the latest git commit? If so, please tell me how.
