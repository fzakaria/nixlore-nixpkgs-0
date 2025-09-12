From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python313Packages.pixelmatch: init at 0.3.0, python313Packages.folium: add pixelmatch
Date: Fri, 12 Sep 2025 09:54:22 +0000
Message-ID: <441404.c3284605400@nixpkgs.nixlore.dev>
In-Reply-To: <441404@nixpkgs.nixlore.dev>
References: <441404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441404#issuecomment-3284605400
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the other PR, it has been mentioned pixelmatch was not maintained (and has been removed from nixpkgs in the past). Maybe it's better to disable tests that depends on it instead of reintroducing it (unless you need it directly)?
