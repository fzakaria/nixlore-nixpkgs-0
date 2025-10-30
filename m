From: "mfenniak" <mfenniak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Thu, 30 Oct 2025 03:30:29 +0000
Message-ID: <449939.c3465984109@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3465984109
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that the approach documented here for overriding the kernel and bisecting is still pretty close to correct, although it's been a couple years: https://mathieu.fenniak.net/bisecting-the-linux-kernel-with-nixos/  

Assuming a typical RC schedule, 6.18.0 final would land about a month from now.
