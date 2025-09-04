From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumps: 5.8.0 -> 5.8.1
Date: Thu, 04 Sep 2025 09:45:39 +0000
Message-ID: <439776.c3252852227@nixpkgs.nixlore.dev>
In-Reply-To: <439776@nixpkgs.nixlore.dev>
References: <439776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439776#issuecomment-3252852227
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nim65s thanks for review, ~~i think it's safe to add "-P openturns" to skip vtk related builds~~ adding "-P openturns" does not skip building vtk.
