From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hadoop: 3.4.1 -> 3.4.2, use jdk21
Date: Thu, 02 Oct 2025 02:39:49 +0000
Message-ID: <442660.c3358819683@nixpkgs.nixlore.dev>
In-Reply-To: <442660@nixpkgs.nixlore.dev>
References: <442660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442660#issuecomment-3358819683
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package build works, but the NixOS test on aarch64-linux is still failing. I'm not sure why the CI is showing it as neutral rather than failed. I'll look into this today.
