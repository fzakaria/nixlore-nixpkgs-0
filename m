From: "shimekukuri" <shimekukuri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-json: cannot handle custom feeds
Date: Tue, 10 Feb 2026 18:09:19 +0000
Message-ID: <439338.c3879876051@nixpkgs.nixlore.dev>
In-Reply-To: <439338@nixpkgs.nixlore.dev>
References: <439338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439338#issuecomment-3879876051
X-GitHub-Login: shimekukuri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was there ever an enhancement issue made for this, or has this just been dead in the water. We are trying to get nix setup for our custom feeds but this has us completely blocked. We're attempting to use GitHub packages which requires auth but there seems to be no attributes to set that would allow us to pass in credentials to allow the fetcher to have access to the credentials.
