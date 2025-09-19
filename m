From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux: processes hang after running elixir process
Date: Fri, 19 Sep 2025 04:52:55 +0000
Message-ID: <443950.c3310553102@nixpkgs.nixlore.dev>
In-Reply-To: <443950@nixpkgs.nixlore.dev>
References: <443950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443950#issuecomment-3310553102
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Computer just hanged any similar circumstances, without the system76-thelio-io.ko (without any system76 modules) in fact loaded, so that isn't it.

Trying the 6.6.103 kernel now.
