From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyline: init at 1.11.0
Date: Mon, 06 Jul 2026 11:25:41 +0000
Message-ID: <538842.r4635362124@nixpkgs.nixlore.dev>
In-Reply-To: <538842@nixpkgs.nixlore.dev>
References: <538842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538842#pullrequestreview-4635362124
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

it works well on my system

set  homemanager config programs.bash.initExtra to `enable -f ${pkgs.flyline}/lib/libflyline.so flyline`

Reviewed-by: mio-aotearoa <mio-aotearoa@users.noreply.github.com>
