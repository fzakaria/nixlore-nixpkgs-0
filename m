From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: 1.7.0 -> 1.9.1
Date: Sun, 24 Aug 2025 19:40:46 +0000
Message-ID: <436251.c3218329102@nixpkgs.nixlore.dev>
In-Reply-To: <436251@nixpkgs.nixlore.dev>
References: <436251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436251#issuecomment-3218329102
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.9.0 is out with both issues fixed, this PR should target that directly and skip 1.8.1

Edit: there are at least two reports that user groups are still being lost: https://github.com/pocket-id/pocket-id/issues/865#issuecomment-3218321393
