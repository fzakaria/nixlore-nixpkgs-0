From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prettier: 3.6.2 -> 3.8.1
Date: Tue, 28 Apr 2026 16:33:45 +0000
Message-ID: <511482.c4337226346@nixpkgs.nixlore.dev>
In-Reply-To: <511482@nixpkgs.nixlore.dev>
References: <511482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511482#issuecomment-4337226346
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some guidance on how to resolve this would be much appreciated as "it builds on my device" be `true`, and no amount of web-searching on my end has so far exposed how to make `builtins.fetchTarball` happy here

you might have https://nix.dev/manual/nix/2.28/command-ref/conf-file#conf-restrict-eval enabled for some reason :man_shrugging: 

(ohhh you meant nixpkgs ci idk why that would happen)
