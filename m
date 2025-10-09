From: "DuarteSJ" <DuarteSJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.qiskit: 2.1.1 -> 2.2.1
Date: Thu, 09 Oct 2025 19:33:14 +0000
Message-ID: <449244.c3387239900@nixpkgs.nixlore.dev>
In-Reply-To: <449244@nixpkgs.nixlore.dev>
References: <449244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449244#issuecomment-3387239900
X-GitHub-Login: DuarteSJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @dgalaavy I am using it right now for a quantum computing project and everything is working fine. With all this in mind I believe the best approach may be to close this pr and open a new one that fixes the entire qiskit "family" and bumps it up to the latest version. I may do that later if you think that's a good idea, but I'm not sure if I should since that pr you shared has been open for a year now...
> 
> @DuarteSJ At least it would be easier to use the packages then, because right now I use that other PR and your branch simultaneously for my QC project. When there is only one PR fixing it all it would be easier to use and to find that one PR

@dgalaavy If you only need qiskit and qiskit-aer you can use my fork. For now I think we should just wait until some "higher-up" tells me how to proceed I guess.
