From: "jgopel" <jgopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins: fix update script writing wrong zipHash
Date: Fri, 09 Oct 2026 19:58:45 +0000
Message-ID: <572162.c6088272723@nixpkgs.nixlore.dev>
In-Reply-To: <572162@nixpkgs.nixlore.dev>
References: <572162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572162#issuecomment-6088272723
X-GitHub-Login: jgopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much for the prompt feedback. As I'm sure you can tell, I'm new to contributing to nixpkgs. Let me take your concerns back and try to come up with a better solution here.

Given that Ryan doesn't seem to be updating a number of these plugins, would you be open to a PR that cleans up the approach more broadly? I obviously have a key concern here in the plugin that I'm using, so I aimed to keep the changeset minimal around that since it's my first contribution and I want to make it as easy as possible for you. I'm happy to adjust to try and solve this problem as a whole rather than being very targeted with it, but I don't want to overstep here.
