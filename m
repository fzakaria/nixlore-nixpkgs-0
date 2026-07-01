From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarqube-cli: init at 0.11.0.1439
Date: Wed, 01 Jul 2026 15:34:22 +0000
Message-ID: <518079.r4610574983@nixpkgs.nixlore.dev>
In-Reply-To: <518079@nixpkgs.nixlore.dev>
References: <518079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518079#pullrequestreview-4610574983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please remove the -bin suffix from the package name, we only track this via meta.sourceProvenance
