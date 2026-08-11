From: "rhousand" <rhousand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yet-another-cloudwatch-exporter: init at 0.67.0
Date: Tue, 11 Aug 2026 16:28:46 +0000
Message-ID: <547172.c5255915182@nixpkgs.nixlore.dev>
In-Reply-To: <547172@nixpkgs.nixlore.dev>
References: <547172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547172#issuecomment-5255915182
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Addressed both — dropped subPackages (all pkg/* tests now run + pass locally), and added Branch/BuildUser ldflags. Left Commit/Date to keep tag-based src. Ready for another look.
