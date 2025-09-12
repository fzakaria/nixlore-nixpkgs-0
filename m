From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.buildEnv: fix venv creation
Date: Fri, 12 Sep 2025 04:06:25 +0000
Message-ID: <442206.c3283576473@nixpkgs.nixlore.dev>
In-Reply-To: <442206@nixpkgs.nixlore.dev>
References: <442206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442206#issuecomment-3283576473
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure fix wrap-python-hook do work, i have not found any example python script that will behave different with optional sitePackages added.
Maybe pip ? I will have a try, compiling.
