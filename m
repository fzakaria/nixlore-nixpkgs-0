From: "Irgendeinwer" <Irgendeinwer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nibbler: init at 2.5.8
Date: Fri, 16 Oct 2026 16:23:33 +0000
Message-ID: <512882.rc4296843647@nixpkgs.nixlore.dev>
In-Reply-To: <512882.rc4294951135@nixpkgs.nixlore.dev>
References: <512882@nixpkgs.nixlore.dev> <512882.rc4294951135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512882#discussion_r4296843647
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nibbler/package.nix b/pkgs/by-name/ni/nibbler/package.nix

@oati it seems you missed declaring `meta.platforms`?
