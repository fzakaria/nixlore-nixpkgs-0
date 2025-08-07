From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asncounter: init at 0.5.0
Date: Thu, 07 Aug 2025 02:54:30 +0000
Message-ID: <430093.c3162241077@nixpkgs.nixlore.dev>
In-Reply-To: <430093@nixpkgs.nixlore.dev>
References: <430093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430093#issuecomment-3162241077
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does seems more like a application than a python package, shouldn't we move it to `pkgs/by-name` and use `buildPythonApplication`?
