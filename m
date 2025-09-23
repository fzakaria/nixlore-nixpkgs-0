From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazytrivy: init at 1.2.0
Date: Tue, 23 Sep 2025 07:50:26 +0000
Message-ID: <445434.c3322818638@nixpkgs.nixlore.dev>
In-Reply-To: <445434@nixpkgs.nixlore.dev>
References: <445434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445434#issuecomment-3322818638
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it run Trivy as a library or as an executable? If the latter, you'd need to wrap the Lazytrivy executable with the Trivy one
