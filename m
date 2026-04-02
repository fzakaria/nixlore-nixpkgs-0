From: "ZZBaron" <ZZBaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uncomment: init at 2.11.0
Date: Thu, 02 Apr 2026 00:35:05 +0000
Message-ID: <446853.rc3025305648@nixpkgs.nixlore.dev>
In-Reply-To: <446853.patch.4e380ed9196b@nixpkgs.nixlore.dev>
References: <446853@nixpkgs.nixlore.dev> <446853.patch.4e380ed9196b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446853#discussion_r3025305648
X-GitHub-Login: ZZBaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/uncomment/package.nix b/pkgs/by-name/un/uncomment/package.nix

```suggestion
changelog = "https://github.com/Goldziher/uncomment/releases/tag/${finalAttrs.tag}";
```
