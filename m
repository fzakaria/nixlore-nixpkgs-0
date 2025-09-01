From: "Keatr0n" <Keatr0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: flutter apps can't find their dynamic ffi libraries
Date: Mon, 01 Sep 2025 12:06:04 +0000
Message-ID: <430528.c3242112736@nixpkgs.nixlore.dev>
In-Reply-To: <430528@nixpkgs.nixlore.dev>
References: <430528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430528#issuecomment-3242112736
X-GitHub-Login: Keatr0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this too.
I had to use an LD_LIBRARY_PATH launch option to get it running, but it's not really a viable long term solution
