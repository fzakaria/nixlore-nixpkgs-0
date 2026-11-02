From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] nixos/apache-httpd: escape hostName in logging directives
Date: Mon, 02 Nov 2026 15:02:09 +0000
Message-ID: <582252.c6580423064@nixpkgs.nixlore.dev>
In-Reply-To: <582252@nixpkgs.nixlore.dev>
References: <582252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582252#issuecomment-6580423064
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is *technically* a breaking change, but every configuration affected by this wouldn't actually work.
