From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttng-ust: fix musl crashes
Date: Tue, 23 Jun 2026 14:45:23 +0000
Message-ID: <534603.c4780416769@nixpkgs.nixlore.dev>
In-Reply-To: <534603@nixpkgs.nixlore.dev>
References: <534603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534603#issuecomment-4780416769
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see you catching a lot of tricky issues like this very early (thank you)! Is this early regression testing for Spectrum? Anything I can be more careful about with testing on my end to make your life easier? I'm not using Spectum (yet!?) but I also care a lot about Musl and QEMU so I'd like to contribute to improving the stability there.
