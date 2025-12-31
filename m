From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-25.11 iteration 2 - 2025-12-27
Date: Wed, 31 Dec 2025 11:15:11 +0000
Message-ID: <475079.c3702003245@nixpkgs.nixlore.dev>
In-Reply-To: <475079@nixpkgs.nixlore.dev>
References: <475079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475079#issuecomment-3702003245
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot!

A mini-reminder that users currently can’t print from graphical interfaces on the latest `nixos-25.11` – since CUPS 2.4.15 released a bug:
* https://github.com/OpenPrinting/cups/issues/1429
* https://github.com/NixOS/nixpkgs/issues/473491
