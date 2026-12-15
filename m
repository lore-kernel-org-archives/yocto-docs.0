Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5537.1797368506579658847
 for <docs@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 13:01:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CA+hrlaY;
 spf=pass (domain: gmail.com, ip: 209.85.208.178, mailfrom: maxin.john@gmail.com)
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3aff2ab0808so11595451fa.0
        for <docs@lists.yoctoproject.org>; Tue, 15 Dec 2026 13:01:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797368505; x=1797973305; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XATbpt/4cUcDNqaCw0lb5oMY4P3n6SRgaZrTIV/5WDw=;
        b=CA+hrlaYVyOQBs2d0LXQfSL3HGA/rjFfrRDh/pK/I58GgwQ1guxC7q/G7JoklXeSKQ
         TmnQUh/f+m8s5UGhf+5sFukze8KuRPWwn8e8bY8yQVuYM+YnSyhFq0n2F8ULqFzFBshx
         BmbLxM/Mp6LWSrtc0Iu6c937LcWbwy+gW5/N3m3IC7KQbjbO1kkuNtbQH1a3d1a8AvE0
         0Q53wbpUk91mJ615DxwIffpFDyt5MElnUE8r/oMMYEcLBS8L1Idb2zIjAYfm5FOfsHNY
         GOkeMuEXABvFt0ib1Q5+Fm4AZdiPaQ75u5PiLQvOE40KURwQbwB19gflK9KnFRWrsNQI
         dPKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368505; x=1797973305;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XATbpt/4cUcDNqaCw0lb5oMY4P3n6SRgaZrTIV/5WDw=;
        b=fHKiMaogHRwClZvtp1xGsqG95Snkm1HL7g5csSyKoxxazIVt2KQxdL+CUm/A57okQG
         Ss1HqVVjcku54EMaLVW9uLii9BDC56c+vQoCv0b2QSnxfmF1TbZh8xJidDW9PcAxEi2O
         xNd0exH7LDjdP7XFEEJ9ubUKeK94t1km1gD4KusF8bImdgtfS2eOylWNEGRKXAmpy62q
         YrTBULl4jm/ohivv82ZJx+fowesY0HO3BIvYc1SLmtr8YvhowlFw13ypGtC5PbGe9Bqn
         M42WFgH2dQGsCDSsT+OXouDBNJeUelKdsnGYcP5Zapg+cura4+rXzqVuKttcPrQTJNEp
         PKgA==
X-Gm-Message-State: AB4q+uFHNMoJlF4iBvIXgLDazpY4vQYVmuK3ekyX5uKyUKNU2ROAXKAR
	+cKeFUHqITtPExHd/27ogplbknYaMPRYGYvviwA9klVGAFXKobCN5qTc1NbHJA==
X-Gm-Gg: AZFdTZdeqK/9C+dXfVH4NEIYT/lddQoYLYDSZlgZ6y/jvsR+QKa7bJuCxaE7JnSVBcS
	Qf4w/w9ZFoBbLPi/om43LpW7xKEU+oIzRWJp5sXIJeLLh8iUhFEC3ByulLrmToZHK3fIKnANXAA
	czlSc6L7whkUFQO9knvpwTqaKsuwrXGUsiZSZ8ryWsqNnEwvwfPsCrlt9iwNC2jsKu3lv8wftS5
	hnNTAyB5pmJ2HnNGFxianmD9kFzp0rfwBHNG4ljtguwpj0RELXh2xhd5y5blws4Exlb69WqEO5S
	YXQelmjpD0hr5J1P8ptKQtmkOGKDg+hTgyrP4vcAVyoI3TyZhgrjZKH/RQTuZ01PJ0jPe7E64Mn
	E3Ot8fCQ6wsfh6vZgT7M8vWQTBgFeZmiHl/NEhMS0BlLrWOtdDtoj6Q+76pZyFePEsHZf9RL/KA
	4B1NxDPNFhaPFcfZIXHPD3s7oUlnhkkGliApcTM2+BwbU/yHSpuq4OC+iDFUxRRk888j5aF5R1e
	fKXpxeCd55BjeGLtIngQeEjtWZpZggwtX0kbbN8amh4x0vu39V7JokeEAHAuatZPn1ImCedWDNA
	VcicPkUZuuxnqMiMFn5hcycLtj/TUuV8wneqKRJyFUX958xMpkrnE/bN/kEHRvM89aBY4dVfBAO
	/o9bJWHNq3uPs5/r5dw76Dgu8udX6GTIJovN2fhb9b7Xq
X-Received: by 2002:a05:6512:609c:b0:5c5:14ec:cd96 with SMTP id 2adb3069b0e04-5c54bc9aa64mr133072e87.9.1797368504169;
        Tue, 15 Dec 2026 13:01:44 -0800 (PST)
Return-Path: <maxin.john@gmail.com>
Received: from Thor.lan (nb6bp2luucgh1ubvhqb-1.v6.elisa-laajakaista.fi. [2001:99a:a58:9b00:9119:221d:45f0:de83])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2a25sm718320e87.13.2026.12.15.13.01.43
        for <docs@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:01:43 -0800 (PST)
From: "Maxin B. John" <maxin.john@gmail.com>
To: docs@lists.yoctoproject.org
Subject: [PATCH 0/4] ref-manual: drop documentation for classes removed from oe-core
Date: Tue, 15 Dec 2026 23:01:38 +0200
Message-ID: <20261215210142.206160-1-maxin.john@gmail.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Tue, 15 Dec 2026 21:01:55 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10964
Content-Type: text/plain; charset="utf-8"

prserv, gzipnative and sdl classes no longer exist in oe-core.
Drop their corresponding entries from the reference manual.

The 5.1 release notes still reference the prserv class label.
Point that reference at the PR service instead.

Maxin B. John (4):
  release-notes-5.1: refer to the PR service instead of prserv
  ref-manual: classes: remove prserv bbclass
  ref-manual: classes: remove gzipnative bbclass
  ref-manual: classes: remove sdl bbclass

 .../migration-guides/release-notes-5.1.rst    |  5 +--
 documentation/ref-manual/classes.rst          | 32 -------------------
 2 files changed, 3 insertions(+), 34 deletions(-)

-- 
2.47.3

