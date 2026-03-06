From: "eprovst" <eprovst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multiviewer-for-f1: 2.5.1 -> 2.7.1
Date: Fri, 06 Mar 2026 23:31:07 +0000
Message-ID: <497318.c4014774326@nixpkgs.nixlore.dev>
In-Reply-To: <497318@nixpkgs.nixlore.dev>
References: <497318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497318#issuecomment-4014774326
X-GitHub-Login: eprovst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am rather new to Nix, but comparing with other packages, I think it should be sufficient to append `jq` to line 103 of `package.nix`.
