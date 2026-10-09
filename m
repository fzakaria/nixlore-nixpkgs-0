From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc4: init at 3.0.24-unstable-2026-10-07
Date: Fri, 09 Oct 2026 10:16:55 +0000
Message-ID: <558714.r5468564185@nixpkgs.nixlore.dev>
In-Reply-To: <558714@nixpkgs.nixlore.dev>
References: <558714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558714#pullrequestreview-5468564185
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pname should be fine, repology should support it. example:

* https://repology.org/project/pcre/versions
* https://repology.org/project/pcre2/versions

diff between `vlc` and `vlc4`:

* https://gist.github.com/pbsds/ea9eb485628c93f8ca4319f7fb94f4f4
* https://gistpreview.github.io/?90f1ec1783d699745594dfa775117d92/diff.patch.html

https://github.com/user-attachments/assets/486de633-1f4b-4e59-aabe-92cca8299f2d

Looks pretty good to me, just a couple of notes
