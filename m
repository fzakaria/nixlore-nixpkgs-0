From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Mon, 15 Sep 2025 20:30:26 +0000
Message-ID: <442652.c3293834962@nixpkgs.nixlore.dev>
In-Reply-To: <442652@nixpkgs.nixlore.dev>
References: <442652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442652#issuecomment-3293834962
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Moving to Python 3.12 is probably the way forward here, for the reasons @eclairevoyant and @emilazy already stated.

I will note that Blender also needs to move as it is currently on 3.11. I got this error when one of Blender packages I added (ipython to have better console inside) pulled in tkintern.
