From: "Jascha-N" <Jascha-N@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: replace timezone hack with even worse timezone hack
Date: Fri, 23 Oct 2026 14:47:25 +0000
Message-ID: <575187.c6367627960@nixpkgs.nixlore.dev>
In-Reply-To: <575187@nixpkgs.nixlore.dev>
References: <575187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575187#issuecomment-6367627960
X-GitHub-Login: Jascha-N
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`steamcmd` fails to run inside the build sandbox because of this change
