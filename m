From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pangolin-cli: 0.16.0 -> 0.17.0
Date: Fri, 18 Sep 2026 20:31:55 +0000
Message-ID: <564306.r5252344626@nixpkgs.nixlore.dev>
In-Reply-To: <564306@nixpkgs.nixlore.dev>
References: <564306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564306#pullrequestreview-5252344626
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a new ldflag: -X github.com/fosrl/cli/internal/version.NewtVersionOverride=${NEWT_VERSION}
