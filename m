From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wget on zfs
Date: Tue, 30 Jun 2026 15:26:33 +0000
Message-ID: <488504.c4845205341@nixpkgs.nixlore.dev>
In-Reply-To: <488504@nixpkgs.nixlore.dev>
References: <488504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488504#issuecomment-4845205341
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the beauties of nixpkgs is that you can easily modify build parameters across the entire ecosystem or on a highly granular level. In my case I found this because I rebuilt a large number of packages at various optimization levels in order to produce a dataset for decompilation research. In the past, I have rebuilt my entire system from mostly scratch to test patches to systemd.

I will send a message to the mailing list.
