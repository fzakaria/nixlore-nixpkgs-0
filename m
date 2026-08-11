From: "Re-Existentialism" <Re-Existentialism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg-full-8.1.2: failed checking for nvcc
Date: Tue, 11 Aug 2026 10:13:50 +0000
Message-ID: <548167.c5251816613@nixpkgs.nixlore.dev>
In-Reply-To: <548167@nixpkgs.nixlore.dev>
References: <548167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548167#issuecomment-5251816613
X-GitHub-Login: Re-Existentialism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it building by adding gavl in the buildInputs for frei0r. I see the fix is already in the master branch tho. So it should be fixed quite soon.
