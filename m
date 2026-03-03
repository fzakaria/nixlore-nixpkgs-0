From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] cargo-tauri: 2.9.4 -> 2.9.6
Date: Tue, 03 Mar 2026 10:08:27 +0000
Message-ID: <490369.c3989980398@nixpkgs.nixlore.dev>
In-Reply-To: <490369@nixpkgs.nixlore.dev>
References: <490369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490369#issuecomment-3989980398
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, this broke build of `dorion` with
> Error Found version mismatched Tauri packages.

/cc the .maintainers: @nyabinary @Aleksanaa @griffi-gh @getchoo
