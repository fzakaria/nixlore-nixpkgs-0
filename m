From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] various: refactor and move to pkgs/by-name
Date: Tue, 10 Feb 2026 17:36:12 +0000
Message-ID: <486114.rc2789337785@nixpkgs.nixlore.dev>
In-Reply-To: <486114.patch.677f75b845fc@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev> <486114.patch.677f75b845fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114#discussion_r2789337785
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shishi/package.nix b/pkgs/by-name/sh/shishi/package.nix

I assume you wanted to keep a nice 0 rebuild count. Do you plan to resolve this in a follow up PR?
