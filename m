From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update jupyterlab, jupyterlite-core, notebook
Date: Wed, 30 Sep 2026 16:10:40 +0000
Message-ID: <568690.c5915107993@nixpkgs.nixlore.dev>
In-Reply-To: <568690@nixpkgs.nixlore.dev>
References: <568690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568690#issuecomment-5915107993
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phanirithvij I have seen this error message before. I don't think this PR introduces it. tensorflow apparently does not work for python314. I found this related issue https://github.com/NixOS/nixpkgs/issues/392602, but it is marked as resolved.
