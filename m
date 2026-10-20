From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk27: init at 27.0.1.1+4
Date: Tue, 20 Oct 2026 23:23:38 +0000
Message-ID: <565775.c6304041883@nixpkgs.nixlore.dev>
In-Reply-To: <565775@nixpkgs.nixlore.dev>
References: <565775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565775#issuecomment-6304041883
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you rebase this on top of the latest `master`, and use the `atLeast` functions that have since been introduced? (adding an `atLeast27` as appropriate)
