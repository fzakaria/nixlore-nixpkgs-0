From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.synchronizer: init at 0.1
Date: Fri, 03 Oct 2025 14:23:38 +0000
Message-ID: <448246.c3365893203@nixpkgs.nixlore.dev>
In-Reply-To: <448246@nixpkgs.nixlore.dev>
References: <448246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448246#issuecomment-3365893203
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in the title (both commit and PR), you must specify full attr path to the package (`ocamlPackages.synchronizer`), so that it's clear
1) for us to see, what you submit, and
2) for CI to know what exactly to build
