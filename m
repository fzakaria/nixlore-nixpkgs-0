From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: build with cmake
Date: Wed, 26 Aug 2026 14:00:44 +0000
Message-ID: <556732.c5426441500@nixpkgs.nixlore.dev>
In-Reply-To: <556732@nixpkgs.nixlore.dev>
References: <556732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556732#issuecomment-5426441500
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i guess the only think this pr might break (apart from consumers of the package outside of nixpkgs) is **the entire nixpkgs build infrastructure** (hydra) :sweat_smile:
