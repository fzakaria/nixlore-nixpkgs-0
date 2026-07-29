From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] nixos/systemd: patch to avoid update-utmp failure with audit 4.2
Date: Wed, 29 Jul 2026 22:31:42 +0000
Message-ID: <547195.c5124038512@nixpkgs.nixlore.dev>
In-Reply-To: <547195@nixpkgs.nixlore.dev>
References: <547195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547195#issuecomment-5124038512
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/547227 now has a utmp nixos test, which starts working with this PR (and hopefully also starts working with the audit update, i did not yet build that far to tell)
