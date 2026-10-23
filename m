From: "abus-sh" <abus-sh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cogfly: init at 1.2.5
Date: Fri, 23 Oct 2026 23:36:40 +0000
Message-ID: <560694.c6376888346@nixpkgs.nixlore.dev>
In-Reply-To: <560694@nixpkgs.nixlore.dev>
References: <560694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560694#issuecomment-6376888346
X-GitHub-Login: abus-sh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed! *Something* changed with Gradle, which required an update to the deps.json file. I hadn't rebased in a while, so I missed that change.
