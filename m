From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spotify: fails to launch
Date: Mon, 01 Sep 2025 23:43:37 +0000
Message-ID: <439333.c3243409695@nixpkgs.nixlore.dev>
In-Reply-To: <439333@nixpkgs.nixlore.dev>
References: <439333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439333#issuecomment-3243409695
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, 
Could you provide more information including what desktop environment/window manager/compositor that you're using, wayland or X-11 as well as the version of spotify installed. This can be found by running `spotify --version` in a terminal. 

And just to be clear, does running `spotify` immediately return or do you have to CTRL-C to stop the process?

I'm unable to reproduce this myself so this extra information could help track down what's gone wrong here.
