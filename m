From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate boot.cleanTmpDir?
Date: Thu, 04 Apr 2024 20:19:29 +0000
Message-ID: <96753.c2038136074@nixpkgs.nixlore.dev>
In-Reply-To: <96753@nixpkgs.nixlore.dev>
References: <96753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96753#issuecomment-2038136074
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that `/etc/tmpfiles.d/tmp.conf` is being ignored.  the oldest file in my /tmp is from february 21, well over 30 days ago, let alone 10.
