From: "Librist-org" <Librist-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printer driver: accessible only via CUPS web interface and not via Gnome settings
Date: Tue, 17 Feb 2026 18:17:03 +0000
Message-ID: <490798.c3916361293@nixpkgs.nixlore.dev>
In-Reply-To: <490798@nixpkgs.nixlore.dev>
References: <490798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490798#issuecomment-3916361293
X-GitHub-Login: Librist-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your reply.

I'm using the Gnome GUI (Settings -> Printers). There's nothing to indicate that it's system-config-printer, but I do have system-config-printer-1.5.18 in /nix/store. 

In any case, my problem is exactly as described here: https://github.com/OpenPrinting/system-config-printer/issues/164

So the problem seems to be upstream (CUPS or system-config-printer) and not related to NixOS?
