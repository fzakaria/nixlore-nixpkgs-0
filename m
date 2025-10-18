From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth-devel: init at 1.19.16.1
Date: Sat, 18 Oct 2025 16:06:20 +0000
Message-ID: <453173.c3418615908@nixpkgs.nixlore.dev>
In-Reply-To: <453173@nixpkgs.nixlore.dev>
References: <453173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453173#issuecomment-3418615908
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's something a module should take care of, not sure it's something to fix in the package. We don't have a `services.wesnothd` module as of now, but it would be cool to have!
