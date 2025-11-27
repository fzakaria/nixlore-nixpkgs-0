From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: prevent start when rebuilding system
Date: Thu, 27 Nov 2025 12:16:44 +0000
Message-ID: <456963.r3514989000@nixpkgs.nixlore.dev>
In-Reply-To: <456963@nixpkgs.nixlore.dev>
References: <456963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456963#pullrequestreview-3514989000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we fix this differently? I also would not want to run the backup when switching but I would like to still manual start it, eg when fixing intermediate issues.
