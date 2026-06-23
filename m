From: "megapixel-code" <megapixel-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mangowc install not possible
Date: Tue, 23 Jun 2026 13:38:26 +0000
Message-ID: <480631.c4779813315@nixpkgs.nixlore.dev>
In-Reply-To: <480631@nixpkgs.nixlore.dev>
References: <480631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480631#issuecomment-4779813315
X-GitHub-Login: megapixel-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your comment is not very clear.

maybe use:
```nix
environement.systemPackages = [
  pkgs.mangowc
];
```
