From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams/gaming: init
Date: Thu, 01 Oct 2026 12:42:26 +0000
Message-ID: <565441.c5931696635@nixpkgs.nixlore.dev>
In-Reply-To: <565441@nixpkgs.nixlore.dev>
References: <565441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565441#issuecomment-5931696635
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the [team already exists and is working](https://github.com/orgs/NixOS/teams/gaming), that is sufficient to merge this IMO. (It's at least what we did with the SDL team)

It seems a `role:maintainer` of the parent team has to approve the child-team request, i.e. one of https://github.com/orgs/NixOS/teams/nixpkgs-maintainers/members?query=role%3Amaintainer. We can probably ping Philip once this is merged. :)

> I'm going to look into getting us an official room in the NixOS Matrix space, but we're using a temporary one for now. :)

It doesn't have to be temporary, you can promote the current one into nixos. _(Any urls used thus far is only a server alias for the room. Rooms themselves are federated.)_ [This pad](https://pad.lassul.us/Nix-Matrix-Suggestions#), linked to from the `#matrix-suggestions:nixos.org` about section, outlines the procedure to have it added to the nixos matrix space.
