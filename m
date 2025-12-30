From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.13-django-5.2.9
Date: Tue, 30 Dec 2025 11:47:23 +0000
Message-ID: <475149.c3699112846@nixpkgs.nixlore.dev>
In-Reply-To: <475149@nixpkgs.nixlore.dev>
References: <475149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475149#issuecomment-3699112846
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Restarted and worke the second time.
@mweinelt 

Unfortunately it consistently fails for me when building for aarch64-linux on my x86_64-linux machine. Not sure if this is due to poor performance (emulation and my computer doesn't have amazing specs) or something else, but it means I haven't been able to deploy to my server in a while. Might be an upstream issue with the tests too
