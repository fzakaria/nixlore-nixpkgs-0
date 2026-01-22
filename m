From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cifs-utils: split bin, dev & man outputs
Date: Thu, 22 Jan 2026 11:32:03 +0000
Message-ID: <482338.c3783913730@nixpkgs.nixlore.dev>
In-Reply-To: <482338@nixpkgs.nixlore.dev>
References: <482338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482338#issuecomment-3783913730
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modified in last force push an occurrence of `pkgs.cifs-utils` instead of `lib.getBin pkgs.cifs-utils` in a certain module file.
