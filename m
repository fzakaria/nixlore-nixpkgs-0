From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc enable-default-pie change breaks at least one exotic cross system
Date: Thu, 09 Oct 2025 05:07:57 +0000
Message-ID: <450146.c3384134124@nixpkgs.nixlore.dev>
In-Reply-To: <450146@nixpkgs.nixlore.dev>
References: <450146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450146#issuecomment-3384134124
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, we nearly went with that `hasSharedLibraries` check [but it seemed unnecessary](https://github.com/NixOS/nixpkgs/pull/439314#discussion_r2337484843).
