From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: remove +1 footer
Date: Fri, 18 Jul 2025 13:27:59 +0000
Message-ID: <426306.c3089487145@nixpkgs.nixlore.dev>
In-Reply-To: <426306@nixpkgs.nixlore.dev>
References: <426306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426306#issuecomment-3089487145
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reasons I like the footer:

* The :+1: reactions help locate community-desired "init at" PRs:
    * Adding `NOT "pull requests you find important" in:body` to these searches decimates the result:
    * [`sort:reactions-+1-desc label:"9.needs: reviewer" label:"8.has: package (new)"`](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+label%3A%229.needs%3A+reviewer%22+label%3A%228.has%3A+package+%28new%29%22+sort%3Areactions-%2B1-desc)
    * [`sort:reactions-+1-desc -involves:@nixos/nixpkgs-committers`](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+-involves%3A0x4A6F+-involves%3A7c6f434c+-involves%3Aaanderse+-involves%3Aabysssol+-involves%3Aacowley+-involves%3Aadamcstephens+-involves%3Aadisbladis+-involves%3Aafh+-involves%3Aaforemny+-involves%3Aajs124+-involves%3AAleksanaa+-involves%3Aalexfmpe+-involves%3Aalyssais+-involves%3Aambroisie+-involves%3Aandir+-involves%3Aandresilva+-involves%3Aanthonyroussel+-involves%3Aarianvp+-involves%3Aartemist+-involves%3AArtturin+-involves%3Aasymmetric+-involves%3Aaszlig+-involves%3AAtemu+-involves%3Aazahi+-involves%3Abachp+-involves%3Abaloo+-involves%3Abalsoft+-involves%3Abbigras+-involves%3Abendlas+-involves%3Abenley+-involves%3Abhipple+-involves%3Abjornfor+-involves%3Abobby285271+-involves%3ABr1ght0ne+-involves%3Ac0bw3b+-involves%3Acab404+-involves%3Acafkafk+-involves%3Acdepillabout+-involves%3Ack3d+-involves%3Acole-h+-involves%3Acolemickens+-involves%3Acollares+-involves%3AConnorBaker+-involves%3Acorngood+-involves%3ADamienCassou+-involves%3ADanielSidhion+-involves%3AdasJ+-involves%3Adavidak+-involves%3ADefelo+-involves%3Adguibert+-involves%3Adomenkozar+-involves%3Adonovanglover+-involves%3Adoronbehar+-involves%3Adotlambda+-involves%3Adrupol+-involves%3Adywedir+-involves%3Aedef1c+-involves%3Aedolstra+-involves%3Aedwtjo+-involves%3AEkleog+-involves%3AElvishJerricco+-involves%3Aemilazy+-involves%3Aemilylange+-involves%3Aemilytrau+-involves%3AEricson2314+-involves%3Aerictapen+-involves%3Aetu+-involves%3Afabaff+-involves%3Afabianhjr+-involves%3Afelschr+-involves%3Afgaz+-involves%3Afigsoda+-involves%3AFliegendeWurst+-involves%3Aflokli+-involves%3Afpletz+-involves%3Africklerhandwerk+-involves%3AFRidh+-involves%3AGabriella439+-involves%3Agador+-involves%3AGaetanLepage+-involves%3Agarbas+-involves%3Agetchoo+-involves%3Aglobin+-involves%3Agrahamc+-involves%3Ah7x4+-involves%3Ahappysalada+-involves%3Ahrdinka+-involves%3Ahsjobeki+-involves%3Aimincik+-involves%3Ainfinisil+-involves%3Aisabelroses+-involves%3Ajagajaga+-involves%3Ajbedo+-involves%3Ajian-lin+-involves%3Ajnsgruk+-involves%3Ajoachifm+-involves%3AJohnAZoidberg+-involves%3Ajokogr+-involves%3Ajopejoe1+-involves%3Ajtojnar+-involves%3AJulienMalka+-involves%3Ajwiegley+-involves%3AK900+-involves%3Akalbasit+-involves%3Akatexochen+-involves%3Akevincox+-involves%3Akhaneliman+-involves%3Akira-bruneau+-involves%3Akirillrdy+-involves%3AKranzes+-involves%3Akubukoz+-involves%3ALassulus+-involves%3Alayus+-involves%3Aleona-ya+-involves%3ALeSuisse+-involves%3Alf-+-involves%3Alovesegfault+-involves%3Alsix+-involves%3Alukegb+-involves%3AMa27+-involves%3Amadjar+-involves%3Amaralorn+-involves%3Amarcusramberg+-involves%3Amarkuskowa+-involves%3Amatteo-pacini+-involves%3Amatthewbauer+-involves%3AMatthewCroughan+-involves%3Amatthiasbeyer+-involves%3Amattpolzin+-involves%3AMic92+-involves%3AMindavi+-involves%3Aminijackson+-involves%3Amisuzu+-involves%3Amkg20001+-involves%3Amsanft+-involves%3Amweinelt+-involves%3Anatsukium+-involves%3Ancfavier+-involves%3ANeQuissimus+-involves%3ANetaliDev+-involves%3Anh2+-involves%3ANickCao+-involves%3ANickHu+-involves%3Anicoonoclaste+-involves%3Aniklaskorz+-involves%3Anikstur+-involves%3Anlewo+-involves%3ANobbZ+-involves%3Anuminit+-involves%3Aonny+-involves%3AOPNA2608+-involves%3Apbsds+-involves%3Apeterhoeg+-involves%3Apeti+-involves%3Aphaer+-involves%3Aphiliptaron+-involves%3Apicnoir+-involves%3Apiegamesde+-involves%3Aprimeos+-involves%3AProfpatsch+-involves%3Aprusnak+-involves%3ApSub+-involves%3Apyrox0+-involves%3Araboof+-involves%3ARaghavSood+-involves%3ARaitoBezarius+-involves%3Ar-burns+-involves%3Areckenrode+-involves%3Arhelmot+-involves%3Arhendric+-involves%3Arickynils+-involves%3Arisicle+-involves%3Arnhmjoj+-involves%3Aroberth+-involves%3Aromildo+-involves%3ARossComputerGuy+-involves%3Aryantm+-involves%3Arycee+-involves%3Asamuela+-involves%3AScrumplex+-involves%3ASebTM+-involves%3AShamrockLee+-involves%3Ashlevy+-involves%3ASigmanificient+-involves%3Asikmir+-involves%3Asiraben+-involves%3Asmancill+-involves%3ASomeoneSerge+-involves%3Asrhb+-involves%3Astepbrobd+-involves%3Asternenseemann+-involves%3Astigtsp+-involves%3AStunkymonkey+-involves%3ASuperSandro2000+-involves%3Asvanderburg+-involves%3Asymphorien+-involves%3Ataku0+-involves%3Atalyz+-involves%3Ateto+-involves%3Atfc+-involves%3Athefloweringash+-involves%3Athiagokokada+-involves%3Athoughtpolice+-involves%3Atie+-involves%3Atimokau+-involves%3Atjni+-involves%3ATomaSajt+-involves%3Atomberek+-involves%3Atomfitzhenry+-involves%3Atomodachi94+-involves%3Atoonn+-involves%3Attuegel+-involves%3AturboMaCk+-involves%3Aturion+-involves%3Aulrikstrid+-involves%3Auninsane+-involves%3Auri-canva+-involves%3Avbgl+-involves%3Avcunat+-involves%3Aveprbl+-involves%3Aviraptor+-involves%3Awegank+-involves%3Awillcohen+-involves%3AWilliButz+-involves%3Awineee+-involves%3Awinterqt+-involves%3Awmertens+-involves%3Awolfgangwalther+-involves%3Axanderio+-involves%3Ayayayayaka+-involves%3AyorickvP+-involves%3Ayurrriq+-involves%3Ayuyuyureka+-involves%3Azakame+-involves%3Azimbatm+-involves%3AZimmi48+-involves%3Azowoq+-involves%3Ar-ryantm+-label%3A%222.status%3A+merge+conflict%22+-label%3A%222.status%3A+stale%22+sort%3Areactions-%2B1-desc)
* The footer invites participation from non-contributors, which after getting a glean into the nixpkgs contribution process may in the future become contributors themselves.
* The footer acts as a reminder that reactions _exists_, which is much easier and better to use than bumping threads with "me too" comments.

I'd love to keep the footer. I won't actively block removing it, however, I will sit on the side and with a slight frowny face (and no lasting resentment).

I will however argue against adding the footer post-creation through a CI action, on the grounds of:

* It being unneccesarly complex.
    * _(yes it could serve as a scaffold for implementing https://github.com/NixOS/nixpkgs/issues/378214 but I doubt that is the plan)_
* It causing dirty edits.
    * Have you ever tried adding reviewers or labels, and have that action wipe out the ones added simultaneously by CI? Yeah, that.
* It consuming unnecesary [CPU minutes](https://github.com/NixOS/nixpkgs/actions/metrics/usage)
    * We currently enjoy a massive amount of free compute, but should not take this for granted.

To counter the arguments in favor of the CI action over just keeping the footer in the template:

* Doing it for consistency:
    * Why is having the footer "Either in every PR or nowhere" a requirement? Yes it initially sounds like some correct thing to expect, but what really is the benefit? It is at best a nice-to-have, not a rule, that most PRs feature that footer.
* It clutters the review template:
    * Objectively yes it expands the size of the template, but I argue that if we drop the massive comment above the footer then the impact on the _perceived_ template size is negligible. That is the metric that really matters.
    * EDIT: it seems that comment is already dropped :+1:
