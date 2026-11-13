From: "that-richan" <that-richan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] revue: init at 0.42.0
Date: Fri, 13 Nov 2026 12:39:43 +0000
Message-ID: <587188.c6853177123@nixpkgs.nixlore.dev>
In-Reply-To: <587188@nixpkgs.nixlore.dev>
References: <587188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587188#issuecomment-6853177123
X-GitHub-Login: that-richan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointers, that makes sense. The repo now has a `default.nix` (plain `nix-env -if …/archive/main.tar.gz` works), and I opened nix-community/NUR#1281 to add the binary package to NUR.
