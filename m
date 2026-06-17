From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zammad: 7.0.1 -> 7.1.0
Date: Wed, 17 Jun 2026 13:58:19 +0000
Message-ID: <532672.c4731050282@nixpkgs.nixlore.dev>
In-Reply-To: <532672@nixpkgs.nixlore.dev>
References: <532672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532672#issuecomment-4731050282
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the changelog, the next minor release Zammad 7.2 will no longer support Elasticsearch 7. NixOS currently doesn't have a package for Elasticsearch 8, so not sure how we are supposed to handle that.

@Radvendii @NetaliDev
