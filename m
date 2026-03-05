From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.ssh2-python
Date: Thu, 05 Mar 2026 21:23:20 +0000
Message-ID: <496616.c4007883118@nixpkgs.nixlore.dev>
In-Reply-To: <496616@nixpkgs.nixlore.dev>
References: <496616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496616#issuecomment-4007883118
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ssh2-python builds just fine, you have some other package with pname `ssh` in your config
