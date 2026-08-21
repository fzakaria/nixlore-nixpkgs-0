From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ena: fix build against Linux 7.2
Date: Fri, 21 Aug 2026 15:29:12 +0000
Message-ID: <554254.c5371905228@nixpkgs.nixlore.dev>
In-Reply-To: <554254@nixpkgs.nixlore.dev>
References: <554254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554254#issuecomment-5371905228
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream ENA driver is *supposed*  to land features faster than the in-tree one.  It not working on a non-default kernel is not a reason for disabling it to me
