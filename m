From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: fix webUISupport build for 0.26.x
Date: Fri, 03 Jul 2026 23:21:25 +0000
Message-ID: <521961.rc3522162528@nixpkgs.nixlore.dev>
In-Reply-To: <521961.rc3500887289@nixpkgs.nixlore.dev>
References: <521961@nixpkgs.nixlore.dev> <521961.rc3500887289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521961#discussion_r3522162528
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix

The issue solved here by the first commit of this pull request was merged separately in #538020. @bglgwyng I think the next step would be to rebase this pull request and drop the first commit that is now already on master.
