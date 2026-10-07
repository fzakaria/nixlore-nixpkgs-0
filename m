From: "alexeyabel" <alexeyabel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update all Ente packages
Date: Wed, 07 Oct 2026 00:42:24 +0000
Message-ID: <570543.c6028301252@nixpkgs.nixlore.dev>
In-Reply-To: <570543@nixpkgs.nixlore.dev>
References: <570543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570543#issuecomment-6028301252
X-GitHub-Login: alexeyabel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback. I created a single PR since upstream restructured Dart packages into a Pub workspace and in general the Ente packages are similar. This lead me to believe that creating and reviewing all changes as one PR would be easier/faster. I had my doubts, though.  I'll create separate PRs and link them here.

@schnow265: I did start all four applications successfully. In addition I had deployed a running instance of the new ente-web and tested it with the new ente-desktop (uploaded and synced an image and viewed a video). I just built ente-auth again; see screenshot.

https://github.com/user-attachments/assets/084783fa-a29c-4d3d-9c58-06d4655a4d50
