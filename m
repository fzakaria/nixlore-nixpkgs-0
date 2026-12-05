From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spandsp: enable __structuredAttrs, modernize
Date: Sat, 05 Dec 2026 04:35:16 +0000
Message-ID: <597682.c7431948683@nixpkgs.nixlore.dev>
In-Reply-To: <597682@nixpkgs.nixlore.dev>
References: <597682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597682#issuecomment-7431948683
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now I suggest to open a pr to master for pkgconfig and license changes. We can avoid unnecessary rebuilds due to __structuredAttrs for now and change it later when we get to update spandsp.
