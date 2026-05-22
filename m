From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_28: drop
Date: Fri, 22 May 2026 14:11:01 +0000
Message-ID: <521611.c4519456999@nixpkgs.nixlore.dev>
In-Reply-To: <521611@nixpkgs.nixlore.dev>
References: <521611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521611#issuecomment-4519456999
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make more sense to mark it with knownVulnerabilities for 25.11 instead of removing it altogether? Given we have a new release coming soon and that immediately makes 25.11 unsupported.
