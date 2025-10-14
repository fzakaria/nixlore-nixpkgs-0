From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] {python3packages.py,}meshlab: 2023.12 -> 2025.07 + use system dependencies , and update dependencies
Date: Tue, 14 Oct 2025 09:53:06 +0000
Message-ID: <445078.rc2428574673@nixpkgs.nixlore.dev>
In-Reply-To: <445078.rc2428469538@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev> <445078.rc2428469538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078#discussion_r2428574673
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinygltf/package.nix b/pkgs/by-name/ti/tinygltf/package.nix

I was the one to introduce that flag upstream in https://github.com/syoyo/tinygltf/pull/504, but I did totally forgot that 🤣 
Thanks, fixed :)
