From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boost191: init at 1.91.0
Date: Fri, 22 May 2026 21:46:49 +0000
Message-ID: <517008.c4522907182@nixpkgs.nixlore.dev>
In-Reply-To: <517008@nixpkgs.nixlore.dev>
References: <517008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517008#issuecomment-4522907182
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How the CI scripts got managed to unpack it?

Or you did not run?

Their .bz2 is broken upstream since 1.91 https://github.com/boostorg/boost/issues/1147 so I had to switch to .gz
