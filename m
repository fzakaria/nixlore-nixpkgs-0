From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfoam: init at 2512
Date: Mon, 12 Oct 2026 06:03:59 +0000
Message-ID: <524003.c6118707794@nixpkgs.nixlore.dev>
In-Reply-To: <524003@nixpkgs.nixlore.dev>
References: <524003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524003#issuecomment-6118707794
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW this build system is bizarre. 

https://github.com/OpenFOAM/OpenFOAM-dev/blob/master/wmake/wmake#L29

It's basically a bunch of bash that generates makefiles
