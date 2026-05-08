From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-shell: fix tecla path patch
Date: Fri, 08 May 2026 12:42:49 +0000
Message-ID: <518038.c4406485043@nixpkgs.nixlore.dev>
In-Reply-To: <518038@nixpkgs.nixlore.dev>
References: <518038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518038#issuecomment-4406485043
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we might need to make sure `tecla` is available in the system in the nixos modules now :thinking: 
adding it to `environment.systemPackages` in the gnome module would work I think?
