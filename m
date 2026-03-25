From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] intel-oneapi.{base,hpc}: unbreak updateScript, update both
Date: Wed, 25 Mar 2026 20:06:41 +0000
Message-ID: <501780.c4129439575@nixpkgs.nixlore.dev>
In-Reply-To: <501780@nixpkgs.nixlore.dev>
References: <501780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501780#issuecomment-4129439575
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Auto-merge seems stuck on ofBorg. As ofBorg is only waiting on darwin (for which there aren't any rebuilds anyways), can this be skipped?
