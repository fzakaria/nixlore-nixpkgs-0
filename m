From: "kim366" <kim366@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calamares Installer: Fails on hardware with insecure packages (e.g., Broadcom on Macs)
Date: Fri, 25 Jul 2025 20:15:35 +0000
Message-ID: <426765.c3120218579@nixpkgs.nixlore.dev>
In-Reply-To: <426765@nixpkgs.nixlore.dev>
References: <426765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426765#issuecomment-3120218579
X-GitHub-Login: kim366
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! In the end, I had to allow the insecure package and install via terminal rather than Calamares. I don't get any WIFI on my Dell XPS 9343 without this package. 

Is there an alternative package? If not, is it wise to exclude this package from the Live CD? If it were not part of the Live CD, I would not have been able to use WIFI at all (although, in the end I didn't, anyways).
