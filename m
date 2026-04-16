From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix icon by moving to valid path
Date: Thu, 16 Apr 2026 07:53:38 +0000
Message-ID: <510472.c4258305357@nixpkgs.nixlore.dev>
In-Reply-To: <510472@nixpkgs.nixlore.dev>
References: <510472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510472#issuecomment-4258305357
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@niklaskorz There are two packages that were copied to hicolor/1024x1024 instead of hicolor/1024x1024/apps; I overlooked them during my search.
I opened #510521 to fix the remaining packages.
