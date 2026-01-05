From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lasuite-docs{,-frontend,-collaboration-server}: 4.1.0 -> 4.2.0
Date: Mon, 05 Jan 2026 10:49:54 +0000
Message-ID: <473649.c3709917308@nixpkgs.nixlore.dev>
In-Reply-To: <473649@nixpkgs.nixlore.dev>
References: <473649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473649#issuecomment-3709917308
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need any module changes to handle the fulltext search feature? [suitenumerique/docs#1276](https://github.com/suitenumerique/docs/pull/1276)

Yep we could add an option to enable/disable fulltext search which will enable an opensearch server.
