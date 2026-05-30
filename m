From: "maleldil" <maleldil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.displayManager.gdm: GDM shows black screen after updating to 50.0
Date: Sat, 30 May 2026 17:38:50 +0000
Message-ID: <523332.c4583578328@nixpkgs.nixlore.dev>
In-Reply-To: <523332@nixpkgs.nixlore.dev>
References: <523332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523332#issuecomment-4583578328
X-GitHub-Login: maleldil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this issue with gdm and available sessions being plasma 6 and niri. I applied the workaround posted by @nikamarisa and GDM now loads and looks to be working properly. I can login to desktop sessions just as before.
