From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/windmill: Add module test
Date: Mon, 10 Nov 2025 22:32:00 +0000
Message-ID: <460410.c3514175981@nixpkgs.nixlore.dev>
In-Reply-To: <460410@nixpkgs.nixlore.dev>
References: <460410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460410#issuecomment-3514175981
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it looks like you need to filter the passthru attribute to only be set on linux
