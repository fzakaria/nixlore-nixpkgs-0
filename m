From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariadb: mark insecure
Date: Sun, 21 Jun 2026 21:06:00 +0000
Message-ID: <533963.c4763289821@nixpkgs.nixlore.dev>
In-Reply-To: <533963@nixpkgs.nixlore.dev>
References: <533963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533963#issuecomment-4763289821
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is Akonadi running it in a way that still has those CVEs relevant, or is it run the DB under the same user with a socket needing to be that user to connect, making MariaDB vulnerabilities pragmatically moot?
