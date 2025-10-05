From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x42-plugins: remove gtk2
Date: Sun, 05 Oct 2025 13:05:37 +0000
Message-ID: <448751.c3369045868@nixpkgs.nixlore.dev>
In-Reply-To: <448751@nixpkgs.nixlore.dev>
References: <448751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448751#issuecomment-3369045868
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review, @Sigmanificient.

I added xmessage, but it is not being found.
I guess I could wrap each of the executables, but I'm not sure if that is worth it.
The standalone binaries are more of an afterthought anyway, this pkg is, as the name implies, all about the plugins.
