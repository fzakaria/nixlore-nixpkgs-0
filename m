From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: fix build with gcc15
Date: Mon, 29 Dec 2025 21:16:22 +0000
Message-ID: <468796.c3697560895@nixpkgs.nixlore.dev>
In-Reply-To: <468796@nixpkgs.nixlore.dev>
References: <468796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468796#issuecomment-3697560895
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thought was to wait until https://github.com/NixOS/nixpkgs/issues/462451 gets resolved, so it at least fully builds.
Seeing as it was not resolved yet, can merge this to get past header errors, but it will not build on linux either way.
