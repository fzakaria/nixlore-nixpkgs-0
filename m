From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millennium: init at 3.6.2
Date: Mon, 19 Oct 2026 02:32:50 +0000
Message-ID: <538226.c6258409850@nixpkgs.nixlore.dev>
In-Reply-To: <538226@nixpkgs.nixlore.dev>
References: <538226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538226#issuecomment-6258409850
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still more complicated than I'd like, but I don't think its possible to simplify it any more. Can only hope the 64-bit steam client simplifies the build process upstream, whenever Valve finally releases it.

From what I've read this week from the 64 bit release, it looks like valve isn't planning on probably ever dropping 32 bit support as they require some libraries in order to allow some games to work

at least that was my understanding

This package will at least allow us to override things as needed, unlike the upstream one
