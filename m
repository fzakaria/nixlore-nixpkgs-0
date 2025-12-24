From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-cdk-cli: init at 2.1100.1
Date: Wed, 24 Dec 2025 11:10:03 +0000
Message-ID: <473650.c3689500181@nixpkgs.nixlore.dev>
In-Reply-To: <473650@nixpkgs.nixlore.dev>
References: <473650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473650#issuecomment-3689500181
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a minor eval failure in `tests` attribute. Proposed a possible fix:
- https://github.com/NixOS/nixpkgs/pull/473831
