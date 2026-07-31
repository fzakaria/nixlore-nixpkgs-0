From: "IZL-01" <IZL-01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freeCAD: Crash on launch
Date: Fri, 31 Jul 2026 13:58:54 +0000
Message-ID: <544607.c5143681760@nixpkgs.nixlore.dev>
In-Reply-To: <544607@nixpkgs.nixlore.dev>
References: <544607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544607#issuecomment-5143681760
X-GitHub-Login: IZL-01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting the same issue, stack trace with segmentation fault, nixos-unstable, subscribed.. I agree, root issue seems to be incompatibility with current python. But not too sure on the 'correct' way to force build and run freecad with a previous version of python without it being system wide and affecting other apps/nixos

I <3 FreeCAD
