From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Wed, 13 Aug 2025 13:31:47 +0000
Message-ID: <433252.r3115796275@nixpkgs.nixlore.dev>
In-Reply-To: <433252@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#pullrequestreview-3115796275
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We should add an variant of opencascade-occt built with vtk support in all-packages.nix that can be used by build123d.
Maybe occtWithVtk？ not sure if it is good compared with opencascade-occtWithVtk or other form.
