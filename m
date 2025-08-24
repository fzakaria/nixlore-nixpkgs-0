From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.sentence-transformers: disable hanging tests on darwin
Date: Sun, 24 Aug 2025 04:28:18 +0000
Message-ID: <436357.c3217759191@nixpkgs.nixlore.dev>
In-Reply-To: <436357@nixpkgs.nixlore.dev>
References: <436357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436357#issuecomment-3217759191
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that these are the same tests that were previously disabled on all darwin platforms: https://github.com/NixOS/nixpkgs/pull/424873/commits/1461cd184c35f84a0e8c165ccb9950d7f2bf5027 but no longer are. @sarahec FYI
