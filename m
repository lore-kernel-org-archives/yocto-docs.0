Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5540.1797368508290016155
 for <docs@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 13:01:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=SAeyiNb7;
 spf=pass (domain: gmail.com, ip: 209.85.167.54, mailfrom: maxin.john@gmail.com)
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c39c3bb0d3so871546e87.2
        for <docs@lists.yoctoproject.org>; Tue, 15 Dec 2026 13:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797368506; x=1797973306; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=s6aTIu3ZLUmJvqJtlG0BMSoNOJig5vh2PGHpxFQF5b4=;
        b=SAeyiNb77/DXMh1giF+2dtlER9gmymrI66fK2ZY9bX1PQC1Druevfxcs5WulbEpZb3
         IiS0e0RRx2LSoSWNhtvg8twbf4tYgyhS53JaBV6knsYgStLIRuEkNPrlu5gUFyQw7jPn
         21FxZuAwxCfDHNwBDcSHwVT4nOJ7MFvzSl0WymNFap6KtGdAYa9hadEGb7VcoG3rb8YJ
         FGGaKGvbY+OlTBjr+5e4TCTmp7zHzVFwkV0ULzsRfne6Ho+aKtoMFWK1oq81pFzWYfBM
         /jWWfDXjGkZQggozVQ2+oUF8GkvYpgchUUS2HktxhYdYr6mnq1uqaAnPtHCsTRvwzVXE
         9JTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368506; x=1797973306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=s6aTIu3ZLUmJvqJtlG0BMSoNOJig5vh2PGHpxFQF5b4=;
        b=kSSK47EsjlEpFWydSjzpl3xqH9vNbqY0ogc6ElNw5GuUu+zRRZFvqU5oeI9iRia1GX
         TnC4R9q+vPl1WMz9rnwZ6Brg0KvsZHx2wn84+MkyWFZCyW4n2xpGixpAailY343dzQIt
         +LhImvDbAOZiBmc8Hej1uSD/hfZPwXBJp6gBWprSznBH2I/eUhX5v5JemC4UbZy7fJtV
         nm/BbpaNpuZ6U21UKO5kEI3LORtkHuonHrZ8PrQex8y5Hlf/0DXEfHOanB++lKd0U4rq
         AKDrbVgZyQYycId/B9Mnin1I2hQ5FcKGrixhAv/7iyeUtkEr1fQ2TpNUwUtSMZCValPo
         l2Xg==
X-Gm-Message-State: AB4q+uGId9wf/HgSJUuIigSpCdsBixXJWZODB1W8kLv2bHC4ezw2hafN
	/W7NQXhYDw+affM0pkTmn1FVDJhPNQqphVGtLQbbCqRNPks5QphAHyoWwWqMOQ==
X-Gm-Gg: AZFdTZenwT8i0MOnKoD53jHH2QM1CGi/449+9UPmWoTZurK4WC2PRcnkmY5YdeDtSUn
	jNxdi12Mq6jYaOjtDSaUOcSQmr8SIhzYjE+0KsjY74ImyHvaJmDTbioyQHlkGD4G/qlgBaqPZ3T
	hNVOJm66jHs8A49nYBBQFlRjyvQnU/KkOGLu8jBL7dtKcZxwqHNOg1t9cdF8RkJHENBXO+n+E0z
	OpbeYfMW0yj2a/PbZjEywfs6eVK7ewtrc1eo3z7qQgVUqUpB3k4xsgwy1GGULgKoJg5NIF5oEj7
	ptAygNdgEdX2iZVGBCUSR3EATSnXGWNVKbDzdASzBFG6ois1yrL11WXv7yd93eNcOP99xzbYpBY
	b0kK8lRN97biieaVVmozNB/WdMhUednpSXH3ubBYJDzMNTCYaZH5/3ylRHcWipVQycIdBL+BqQh
	ZtuR6om/1dM63mHYLRZMRhaUidfyDaFob0eoJn9jrM1SFF70H6jDFgBx2ZwELbESqTc4bOW0ElV
	jR4xvCQWcsow1xseWdQ8g5TH6PGNR0C58RRInkHgb8e6EUYDlWWCv4zSlrydF1brb1sVHJ+4IZK
	eVL415YqhffNmN2GEYTlv0IDhJJnSs7XdtaZgPIiZrL0neciw2pFmxxGBKD0Kjam0oexQbykSsr
	wHGssBQfUZzQFEYqBSfV2PdfPmpiil5Gff49Uv/h3X77y
X-Received: by 2002:a05:6512:448a:b0:5c3:ab61:26e8 with SMTP id 2adb3069b0e04-5c54bca9c51mr119192e87.6.1797368506205;
        Tue, 15 Dec 2026 13:01:46 -0800 (PST)
Return-Path: <maxin.john@gmail.com>
Received: from Thor.lan (nb6bp2luucgh1ubvhqb-1.v6.elisa-laajakaista.fi. [2001:99a:a58:9b00:9119:221d:45f0:de83])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2a25sm718320e87.13.2026.12.15.13.01.44
        for <docs@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:01:44 -0800 (PST)
From: "Maxin B. John" <maxin.john@gmail.com>
To: docs@lists.yoctoproject.org
Subject: [PATCH 1/4] release-notes-5.1: refer to the PR service instead of prserv
Date: Tue, 15 Dec 2026 23:01:39 +0200
Message-ID: <20261215210142.206160-2-maxin.john@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215210142.206160-1-maxin.john@gmail.com>
References: <20261215210142.206160-1-maxin.john@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Tue, 15 Dec 2026 21:01:55 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10965
Content-Type: text/plain; charset="utf-8"

The prserv class was removed from oe-core in commit 48d782322997
("prserv.bbclass: remove it since it is null"). Since this note is
about the PR service rather than the class, refer to the PR service
documentation.

Signed-off-by: Maxin B. John <maxin.john@gmail.com>
---
 documentation/migration-guides/release-notes-5.1.rst | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/documentation/migration-guides/release-notes-5.1.rst b/documentation/migration-guides/release-notes-5.1.rst
index dc770ebc39b6..f75bea8f22d0 100644
--- a/documentation/migration-guides/release-notes-5.1.rst
+++ b/documentation/migration-guides/release-notes-5.1.rst
@@ -178,8 +178,9 @@ New Features / Enhancements in 5.1
    -  Hashserv: add a batch stream API that reduces the round trip latency on the
       server.
 
-   -  The :ref:`ref-classes-prserv` class now uses a shared sqlite3 database to
-      allow multiple processes to access the database.
+   -  The :ref:`PR service <dev-manual/packages:working with a pr service>` now
+      uses a shared sqlite3 database to allow multiple processes to access the
+      database.
 
    -  The Python codeparser now skips the checksumming of external Python
       modules imported with ``from module import something``.
-- 
2.47.3

