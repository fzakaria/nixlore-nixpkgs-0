From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box_unstable: init at 1.14.0-alpha.34
Date: Thu, 25 Jun 2026 09:07:05 +0000
Message-ID: <535040.c4797592096@nixpkgs.nixlore.dev>
In-Reply-To: <535040@nixpkgs.nixlore.dev>
References: <535040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535040#issuecomment-4797592096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally we want to avoid packaging multiple versions of the same package if possible. If the tool is really required on the latest prerelease we should probably just update the existing package.
