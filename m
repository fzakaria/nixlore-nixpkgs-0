From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: 1.130.0 -> 1.131.0
Date: Sun, 07 Dec 2025 19:45:39 +0000
Message-ID: <468700.c3623087306@nixpkgs.nixlore.dev>
In-Reply-To: <468700@nixpkgs.nixlore.dev>
References: <468700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468700#issuecomment-3623087306
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems that we need now mincore syscall to be enabled. 
Update works on my system after altering the module accordingly
