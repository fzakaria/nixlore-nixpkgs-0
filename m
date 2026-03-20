From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivy: 0.69.4 -> 0.69.3
Date: Fri, 20 Mar 2026 12:16:32 +0000
Message-ID: <501606.c4097610959@nixpkgs.nixlore.dev>
In-Reply-To: <501606@nixpkgs.nixlore.dev>
References: <501606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501606#issuecomment-4097610959
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The downgrade looks like a good step, so I'm merging that immediately.  (I checked that it really is)  Still, other steps might be considered, e.g.
> uh, going by that blog post maybe we should just be slapping knownVulnerabilities on this thing or removing it...
