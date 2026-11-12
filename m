From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: add missing mimeTypes
Date: Thu, 12 Nov 2026 14:06:48 +0000
Message-ID: <587164.r5875801468@nixpkgs.nixlore.dev>
In-Reply-To: <587164@nixpkgs.nixlore.dev>
References: <587164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587164#pullrequestreview-5875801468
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

thanks @Syriiin! built it on x86_64-linux, the generated .desktop passes desktop-file-validate, update-desktop-database registers x-scheme-handler/bruno correctly and xdg-mime resolves it to bruno.desktop. lgtm

Reviewed-by: samirbgno <samirbgno@users.noreply.github.com>
