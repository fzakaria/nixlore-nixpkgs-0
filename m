From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Review and clean up system.requiredKernelConfig in the systemd module
Date: Thu, 04 Jun 2026 12:39:25 +0000
Message-ID: <522946.c4622215274@nixpkgs.nixlore.dev>
In-Reply-To: <522946@nixpkgs.nixlore.dev>
References: <522946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522946#issuecomment-4622215274
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now this is just noise, so we might as well remove it. Once there is a proper system in place that actually uses this information we can re-add it.
