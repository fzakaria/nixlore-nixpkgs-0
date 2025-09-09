From: "Ezjfc" <Ezjfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdustry: init at 1.2-unstable-2025-09-18
Date: Tue, 09 Sep 2025 14:32:34 +0000
Message-ID: <436806.c3271015109@nixpkgs.nixlore.dev>
In-Reply-To: <436806@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806#issuecomment-3271015109
X-GitHub-Login: Ezjfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since fau.nix is uncomplicated, we can include it as a subpackage within animdustry's package.nix like so:

Hi, `fau` was moved to its own file as requested by @ RossSmyth, please see https://github.com/NixOS/nixpkgs/pull/436806#discussion_r2298530334.

Since this change has already been made, I believe it would be better to keep it this way,
