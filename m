From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: merge with `ghostty-bin`
Date: Fri, 24 Oct 2025 07:11:26 +0000
Message-ID: <455142.c3441442707@nixpkgs.nixlore.dev>
In-Reply-To: <455142@nixpkgs.nixlore.dev>
References: <455142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455142#issuecomment-3441442707
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And small note: this kind of merge would make it a bit easier to share the wrapper introduced in https://github.com/NixOS/nixpkgs/pull/453416 between both versions of Ghostty for Linux and Mac. This would hopefully also allow for nix-darwin to use it, as well as home-manager
