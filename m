From: "donteiser" <donteiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GIMP crashes reliably on NixOS 25.11 and latest KDE
Date: Fri, 26 Jun 2026 21:51:10 +0000
Message-ID: <535813.c4813675405@nixpkgs.nixlore.dev>
In-Reply-To: <535813@nixpkgs.nixlore.dev>
References: <535813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535813#issuecomment-4813675405
X-GitHub-Login: donteiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was fixed by removing ~/.config/GIMP/3.0 and ~/.config/GIMP/3.1 directories.
