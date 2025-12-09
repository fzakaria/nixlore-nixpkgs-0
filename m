From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] docker_29: init at 29.1.2, docker_28: 28.5.1 -> 28.5.2, docker: default to docker_29
Date: Tue, 09 Dec 2025 11:18:47 +0000
Message-ID: <469042.c3631708033@nixpkgs.nixlore.dev>
In-Reply-To: <469042@nixpkgs.nixlore.dev>
References: <469042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469042#issuecomment-3631708033
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest removing the commit that changes the default docker version. I can create a manual backport PR without it, too.
