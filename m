From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plakar: 1.0.6 -> 1.1.3
Date: Tue, 16 Jun 2026 20:59:12 +0000
Message-ID: <532041.c4723599530@nixpkgs.nixlore.dev>
In-Reply-To: <532041@nixpkgs.nixlore.dev>
References: <532041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532041#issuecomment-4723599530
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin test failures could possibly be fixed by adding `__darwinAllowLocalNetworking = true;`
