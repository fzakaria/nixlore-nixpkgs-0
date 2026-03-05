From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk_9_6: init at 9.6.0
Date: Thu, 05 Mar 2026 15:15:26 +0000
Message-ID: <496715.c4005800694@nixpkgs.nixlore.dev>
In-Reply-To: <496715@nixpkgs.nixlore.dev>
References: <496715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496715#issuecomment-4005800694
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It trigger rebuild of openusd on darwin cause of https://github.com/NixOS/nixpkgs/blob/80bdc1e5ce51f56b19791b52b2901187931f5353/pkgs/development/python-modules/openusd/default.nix#L82
