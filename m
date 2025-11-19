From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-shell: fix build
Date: Wed, 19 Nov 2025 23:13:54 +0000
Message-ID: <462814.r3485085188@nixpkgs.nixlore.dev>
In-Reply-To: <462814@nixpkgs.nixlore.dev>
References: <462814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462814#pullrequestreview-3485085188
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You need import `fetchPypi` (https://github.com/NixOS/nixpkgs/actions/runs/19458418456/job/55676848679?pr=462814#step:7:439)
