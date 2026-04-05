From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5_2: init at 2.2.0
Date: Sun, 05 Apr 2026 20:57:14 +0000
Message-ID: <482818.c4189517195@nixpkgs.nixlore.dev>
In-Reply-To: <482818@nixpkgs.nixlore.dev>
References: <482818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482818#issuecomment-4189517195
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

testers.hasCmakeConfigModules  check if we can import hdf5-config.cmake, we should pass that check for downstream to use the cmake configure file
