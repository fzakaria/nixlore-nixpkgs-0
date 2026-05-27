From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: reduce // merges, optimize ++ chains across hot paths
Date: Wed, 27 May 2026 16:56:45 +0000
Message-ID: <506793.c4556713911@nixpkgs.nixlore.dev>
In-Reply-To: <506793@nixpkgs.nixlore.dev>
References: <506793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506793#issuecomment-4556713911
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its net negative in lines and we already merged a lot of small perf prs, wall-time improvements are expected to be small
