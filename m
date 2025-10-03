From: "Lokito23" <Lokito23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.dolphin: crashes upon trying to access a samba shared folder
Date: Fri, 03 Oct 2025 12:27:39 +0000
Message-ID: <448208.c3365495905@nixpkgs.nixlore.dev>
In-Reply-To: <448208@nixpkgs.nixlore.dev>
References: <448208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448208#issuecomment-3365495905
X-GitHub-Login: Lokito23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, since the system did update, I checked with `nix-info -m`, and this was the new result:

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`
