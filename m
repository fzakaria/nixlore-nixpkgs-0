From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coloquinte: 0.3.1 -> 0.4.3
Date: Thu, 08 Jan 2026 16:45:48 +0000
Message-ID: <477801.c3724735056@nixpkgs.nixlore.dev>
In-Reply-To: <477801@nixpkgs.nixlore.dev>
References: <477801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477801#issuecomment-3724735056
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coloquinte Place&Route depends on lemon-graph, not the other way around. We don't currently have anything that depends on Coloquinte Place&Route. If the tests pass I say go for it.
