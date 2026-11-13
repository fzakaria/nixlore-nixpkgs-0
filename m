From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet: november 2026 releases
Date: Fri, 13 Nov 2026 02:20:51 +0000
Message-ID: <586420.c6841894730@nixpkgs.nixlore.dev>
In-Reply-To: <586420@nixpkgs.nixlore.dev>
References: <586420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586420#issuecomment-6841894730
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just setting this back to draft because there's some serious breakage on darwin.  The fork of sigtool we use (in dotnet/sigtool.nix) needs to be rebased, which shouldn't be too much work.
