From: "mlncn" <mlncn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: fails to start from master (c87bac051e49) with missing module
Date: Wed, 25 Feb 2026 05:48:10 +0000
Message-ID: <492121.c3957003535@nixpkgs.nixlore.dev>
In-Reply-To: <492121@nixpkgs.nixlore.dev>
References: <492121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492121#issuecomment-3957003535
X-GitHub-Login: mlncn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK thanks.  I had done a `nixos-rebuild switch --upgrade-all` twice this morning. 😂   A lot more updates came in on the third try— had to drop comaps and some other packages that were breaking, but Signal is the important one and it is all set now, thank you!
