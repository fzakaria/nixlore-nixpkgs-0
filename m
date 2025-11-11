From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: 0.1-9787-unstable-2025-10-13 -> 0.1-9903
Date: Tue, 11 Nov 2025 02:23:37 +0000
Message-ID: <459495.c3514707291@nixpkgs.nixlore.dev>
In-Reply-To: <459495@nixpkgs.nixlore.dev>
References: <459495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459495#issuecomment-3514707291
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also figured it would be a poor approach. I think the best thing is to just maintain a polite distance.

Though in future updates, I'll propose adding an toggle-able appimage package output that fetches the appimage artifact from the GitHub Releases page and also re-insert some previous patches (mainly just the git version-info one).

As per https://creativecommons.org/licenses/by-nc-nd/4.0/legalcode.en Section 2(a)(4)

> Media and formats; technical modifications allowed . The Licensor authorizes You to exercise the Licensed Rights in all media and formats whether now known or hereafter created, and to make technical modifications necessary to do so. The Licensor waives and/or agrees not to assert any right or authority to forbid You from making technical modifications necessary to exercise the Licensed Rights, including technical modifications necessary to circumvent Effective Technological Measures. For purposes of this Public License, simply making modifications authorized by this Section 2(a)(4) never produces Adapted Material. 

Funnily enough the Creative Commons licensing on source code actually gives us pretty much all rights in terms of repairing functionality during compilation even if we disregard not actually distributing anything besides a build script.
