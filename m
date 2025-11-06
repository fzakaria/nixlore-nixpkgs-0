From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ente-auth: broken?
Date: Thu, 06 Nov 2025 09:06:27 +0000
Message-ID: <459076.c3496017291@nixpkgs.nixlore.dev>
In-Reply-To: <459076@nixpkgs.nixlore.dev>
References: <459076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459076#issuecomment-3496017291
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking issue at upstream: https://github.com/juliansteenbakker/flutter_secure_storage/issues/778

I added `services.gnome.gnome-keyring.enable = true` when I installed `ente-auth`, were you using it previously without gnome-keyring?
