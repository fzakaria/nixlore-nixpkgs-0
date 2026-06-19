From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libultrahdr: fix i686-linux build and unrestrict `meta.platforms`
Date: Fri, 19 Jun 2026 03:52:19 +0000
Message-ID: <533168.c4748346965@nixpkgs.nixlore.dev>
In-Reply-To: <533168@nixpkgs.nixlore.dev>
References: <533168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533168#issuecomment-4748346965
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code LGTM, but I can’t test this since I don’t have access to a machine with that architecture, e.g. `i686-linux`.

cc @OPNA2608, who submitted the PR #527782 to restrict `meta.platforms`.

close: #532626
