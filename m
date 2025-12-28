From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rakudo: fix wrapper
Date: Sun, 28 Dec 2025 16:20:01 +0000
Message-ID: <474826.c3694862517@nixpkgs.nixlore.dev>
In-Reply-To: <474826@nixpkgs.nixlore.dev>
References: <474826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474826#issuecomment-3694862517
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa Try building on darwin with `sandbox = false`, it's currently failing due to sandbox issues.
