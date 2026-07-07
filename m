From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: fix webUISupport build for 0.26.x
Date: Tue, 07 Jul 2026 13:28:58 +0000
Message-ID: <521961.rc3536825073@nixpkgs.nixlore.dev>
In-Reply-To: <521961.rc3500887289@nixpkgs.nixlore.dev>
References: <521961@nixpkgs.nixlore.dev> <521961.rc3500887289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521961#discussion_r3536825073
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix

Yes, that sounds right. Would you be able to reimplement that based on the implementation in #534687?
