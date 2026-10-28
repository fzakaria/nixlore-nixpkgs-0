From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Packages whose repository is archived
Date: Wed, 28 Oct 2026 16:34:04 +0000
Message-ID: <579923.c6474748569@nixpkgs.nixlore.dev>
In-Reply-To: <579923@nixpkgs.nixlore.dev>
References: <579923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579923#issuecomment-6474748569
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But removing packages is not part of the breaking change restrictions, see [#578188 (comment)](https://github.com/NixOS/nixpkgs/pull/578188#issuecomment-6383548490)

Thank you, I missed that discussion. I assumed it was best to avoid dropping packages for now due to https://github.com/NixOS/nixpkgs/issues/576945#issuecomment-6431847958, but it makes sense to be okay to drop leaf packages. I will update the comment to reflect that.
