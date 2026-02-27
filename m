From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unittcms: init at 1.0.0-beta.27
Date: Fri, 27 Feb 2026 11:35:22 +0000
Message-ID: <494637.c3972457290@nixpkgs.nixlore.dev>
In-Reply-To: <494637@nixpkgs.nixlore.dev>
References: <494637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494637#issuecomment-3972457290
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still largely based on the original structure. Though I don't think nix-update-script will know how to update npm hash inside the sub packages, would it? So it might have to be 2 separate packages? If there is better way to do it please let me know.
