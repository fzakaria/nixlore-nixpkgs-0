From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Revert libx refactor
Date: Wed, 06 Aug 2025 11:19:47 +0000
Message-ID: <431418.c3159745954@nixpkgs.nixlore.dev>
In-Reply-To: <431418@nixpkgs.nixlore.dev>
References: <431418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431418#issuecomment-3159745954
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounded like you weren't sure whether the presented solution was correct. I know nearly nothing about x11 but I know that this change broke staging. If you're confident that https://github.com/NixOS/nixpkgs/pull/431322 is the right solution I'm happy to go that route, but I want to do it rather quickly.
