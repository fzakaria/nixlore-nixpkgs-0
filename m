From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] languagetool: use minimal jre
Date: Sun, 01 Feb 2026 12:16:28 +0000
Message-ID: <483238.r3735627646@nixpkgs.nixlore.dev>
In-Reply-To: <483238@nixpkgs.nixlore.dev>
References: <483238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483238#pullrequestreview-3735627646
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks good!

A small nit with the commits: 1cff77119c03c0d317ec765deb00eb40e9c7bca2 should be before e3b00bfa8ca04b0593dfa68db72d97ab8f1cc0ee, or they should be merged into a single commit, because on 1cff77119c03c0d317ec765deb00eb40e9c7bca2 the src is still 404.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
