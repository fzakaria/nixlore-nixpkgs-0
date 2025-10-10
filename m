From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picotool: 2.1.1 -> 2.2.0-a4
Date: Fri, 10 Oct 2025 23:11:35 +0000
Message-ID: <450680.c3392547030@nixpkgs.nixlore.dev>
In-Reply-To: <450680@nixpkgs.nixlore.dev>
References: <450680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450680#issuecomment-3392547030
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.2.0 already has support for Mbed TLS 3: https://github.com/raspberrypi/picotool/pull/219. Switching the dependency version should be all that’s required.
