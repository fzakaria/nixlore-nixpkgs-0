From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Split silverbullet
Date: Tue, 21 Apr 2026 21:59:18 +0000
Message-ID: <511573.c4292117599@nixpkgs.nixlore.dev>
In-Reply-To: <511573@nixpkgs.nixlore.dev>
References: <511573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511573#issuecomment-4292117599
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I did a quick vibecoding pass on moving silverbullet package to source build:
https://github.com/gleber/nixpkgs/blob/0fc1af7b7f54d72afdcaeec527c649048cbfe90b/pkgs/by-name/si/silverbullet/package.nix

But haven't created a PR for it yet.  I have no strong preference which exact PR goes in and in which order they go in - as long as in the end we have all silverbullet stuff in nixpkgs and done according to best practices :)
