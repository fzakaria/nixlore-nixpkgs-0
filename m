From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove Java 23
Date: Mon, 22 Sep 2025 19:53:30 +0000
Message-ID: <444846.c3321213939@nixpkgs.nixlore.dev>
In-Reply-To: <444846@nixpkgs.nixlore.dev>
References: <444846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444846#issuecomment-3321213939
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomodachi94 There's a PR to move Sparrow to JDK 24:

* https://github.com/NixOS/nixpkgs/pull/445018

and we're working on moving to JDK 25 which is going to require an update to Sparrow upstream or a significant patch.
