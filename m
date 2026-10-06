From: "LucasTavaresA" <LucasTavaresA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: reject prefix/suffix with an empty path segment
Date: Tue, 06 Oct 2026 16:56:21 +0000
Message-ID: <548442.c6021209195@nixpkgs.nixlore.dev>
In-Reply-To: <548442@nixpkgs.nixlore.dev>
References: <548442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548442#issuecomment-6021209195
X-GitHub-Login: LucasTavaresA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is one of the most common cases of a sentinel value possible (empty for default), im impressed it currently hit just 2 things
