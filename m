From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docker_29: init at 29.1.2
Date: Fri, 05 Dec 2025 23:28:39 +0000
Message-ID: <468198.c3618953250@nixpkgs.nixlore.dev>
In-Reply-To: <468198@nixpkgs.nixlore.dev>
References: <468198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468198#issuecomment-3618953250
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @fabianhjr I think docker: 28 -> 29 should also be in the second PR, not the first, right? (We wouldn't backport the major version bump.)

I think we could if the default version is EOL, just not dropping the docker_28 package.
