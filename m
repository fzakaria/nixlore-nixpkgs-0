From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] far2l: remove PCRE, m4 and debugpy dependencies
Date: Sun, 10 Aug 2025 05:51:11 +0000
Message-ID: <432441.r3103473861@nixpkgs.nixlore.dev>
In-Reply-To: <432441@nixpkgs.nixlore.dev>
References: <432441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432441#pullrequestreview-3103473861
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to Nixpkgs — please follow our contribution guidelines and rename your commit and PR accordingly to something like "far2l: remove PCRE dependency".

CI is failing since PCRE is still used on line 73.
