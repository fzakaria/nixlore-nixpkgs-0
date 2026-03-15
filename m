From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebrowser-quantum: 1.1.0-stable -> 1.2.2-stable
Date: Sun, 15 Mar 2026 12:23:20 +0000
Message-ID: <497699.rc2936673353@nixpkgs.nixlore.dev>
In-Reply-To: <497699.patch.0dd7532c0d81@nixpkgs.nixlore.dev>
References: <497699@nixpkgs.nixlore.dev> <497699.patch.0dd7532c0d81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497699#discussion_r2936673353
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filebrowser-quantum/package.nix b/pkgs/by-name/fi/filebrowser-quantum/package.nix

```suggestion
    "-X github.com/gtsteffaniak/filebrowser/backend/version.Version=${version}"
```
