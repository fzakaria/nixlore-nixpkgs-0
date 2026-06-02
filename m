From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: disable flake auto-detection when --file or --attr is used
Date: Tue, 02 Jun 2026 20:36:18 +0000
Message-ID: <527046.r4413441072@nixpkgs.nixlore.dev>
In-Reply-To: <527046@nixpkgs.nixlore.dev>
References: <527046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527046#pullrequestreview-4413441072
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we add some tests here? I want to eventually rewrite the argument parser part but I will need a robust test suite to make sure nothing breaks.
