From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Sat, 06 Sep 2025 05:39:30 +0000
Message-ID: <433247.c3261021354@nixpkgs.nixlore.dev>
In-Reply-To: <433247@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#issuecomment-3261021354
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont have the commit bit, but i can help reviewing build123d and ask for commit once the recipe is clear and nixpkgs-review happy. Seperate pr with less commits will be more likely reviewed/merged by community. If you worry about python3Packages.build123 not fully merged into nixpkgs. We can go first with python3Packages.cadquery-ocp. I will give it  a try to package python3Packages.cadquery-ocp as a standalone derivation so i know what happned during configurePhase/buildPhase.
