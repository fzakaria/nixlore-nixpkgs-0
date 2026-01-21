From: "camelpunch" <camelpunch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio: fixes the onset detection when started from the desktop
Date: Wed, 21 Jan 2026 14:55:25 +0000
Message-ID: <482022.c3778559477@nixpkgs.nixlore.dev>
In-Reply-To: <482022@nixpkgs.nixlore.dev>
References: <482022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482022#issuecomment-3778559477
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out my eyes were being too hopeful. I was looking at quite a rhythmic sample whose beats fell onto a grid - the offset detection is still broken after the new `~/.BitwigStudio`.
