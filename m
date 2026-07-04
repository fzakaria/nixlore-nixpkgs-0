From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/matrix-authentication-service: fix extra config file loading
Date: Sat, 04 Jul 2026 14:05:46 +0000
Message-ID: <537261.c4882331570@nixpkgs.nixlore.dev>
In-Reply-To: <537261@nixpkgs.nixlore.dev>
References: <537261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537261#issuecomment-4882331570
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 do you think we should enhance the prestart script to also do the substitution of the CREDENTIALS_DIRECTORY for the extraConfigFiles ?
