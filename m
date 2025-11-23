From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: patch go version req in vendor/modules.txt and by regex
Date: Sun, 23 Nov 2025 14:34:53 +0000
Message-ID: <455475.c3568021249@nixpkgs.nixlore.dev>
In-Reply-To: <455475@nixpkgs.nixlore.dev>
References: <455475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455475#issuecomment-3568021249
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shawn8901 I think we relied on a go major version mismatch for quite a bit. Maybe we shouldn't have, so let's do that patch.
