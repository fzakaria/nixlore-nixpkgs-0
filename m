From: "hrrs01" <hrrs01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urdf-viz: init at 0.46.1
Date: Sat, 13 Dec 2025 12:20:17 +0000
Message-ID: <470290.c3649331953@nixpkgs.nixlore.dev>
In-Reply-To: <470290@nixpkgs.nixlore.dev>
References: <470290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470290#issuecomment-3649331953
X-GitHub-Login: hrrs01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed comments, I'll make sure to keep them in mind for next time!
I believe all of the comments should be resolved, and I also removed the leftover `pkgs` references. 
Program still builds and runs properly, and I am able to both show and move the urdf model with the binary in the `result` symlink.
