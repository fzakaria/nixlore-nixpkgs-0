From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-zlib: disable tests
Date: Sun, 01 Mar 2026 12:09:00 +0000
Message-ID: <494567.c3979842557@nixpkgs.nixlore.dev>
In-Reply-To: <494567@nixpkgs.nixlore.dev>
References: <494567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494567#issuecomment-3979842557
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering the only thing depending on it - `guix` does not build, seems like tests at least are not the only problem.
