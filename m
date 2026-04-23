From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] various: remove duplicated `v` prefix in changelog url
Date: Thu, 23 Apr 2026 07:17:13 +0000
Message-ID: <512551.c4302433330@nixpkgs.nixlore.dev>
In-Reply-To: <512551@nixpkgs.nixlore.dev>
References: <512551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512551#issuecomment-4302433330
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Automated with the following script.

Could you share please the exact shell command with which you ran that Nix expression? Also, have you considered piping these `changelog` URLs to `curl -L --silent` just to check they are not 404?
