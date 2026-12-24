Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.16656.1798147555967475276
 for <docs@lists.yoctoproject.org>;
 Thu, 24 Dec 2026 13:25:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=rA+jqegm;
 spf=pass (domain: gmail.com, ip: 209.85.221.42, mailfrom: nazimberkane97@gmail.com)
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f1507310a7so511843f8f.0
        for <docs@lists.yoctoproject.org>; Thu, 24 Dec 2026 13:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798147554; x=1798752354; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Fzq29o6uqH1o23musnDU9uupc0W9OhPX/CMO3iDJGo=;
        b=rA+jqegmuNn9k1Iz/LxWHg+UVDrVG03X1SF6EWO5TOvbp14aT2THw/HreBXOsFif7Z
         a+yugOMLxlwqx45QdOGO0JFTxqeWPUs83jhgQ7ta8Zj9mYxCBrou8MIB70w7BqTrPmJ/
         e6rCC8Cm8YTqNPRbRsbz/43hIlEBItH42lbvF6zXkppgBiykFvXd2C5V884oE01oCtWG
         VaRCuJj95tCHeEurglj7bLD7uvprfEcO6hgHqcUCs8YVv46KVCgHBQGhvA17M65yU9Et
         AtU8SfexajfvR5FtLK0SpsPq2B3g0Kdeu7UL9LZbYaGh4uuNFXEqZmfVM12tj8k/SX/Q
         dSeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798147554; x=1798752354;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Fzq29o6uqH1o23musnDU9uupc0W9OhPX/CMO3iDJGo=;
        b=QskqBgxPx7iO1AcbCYxAzARY9iB+pX+r62odr0RWbyqn6bU9buC5d6cS5pTfSfd5j6
         G+9yJSSGbvbTpNxRFoWwKnbOdHdNFBze8CA9463NGrepRhLhsTbTIhvrFN+63+aw2OHS
         euyhBlvn5C3jU0574ZZ37TdWtCP7keKNBIZqOm498e2TvyNr3wRtVSKJNPDCVoGPFxrs
         aS2PTTvJHmvjzNH0up5mR2m7x3Dr5HhPtovVn9QSOQ+IMzjPD/3oSvhrIBw96J9YX9jS
         CEYkwiSWZxfZwf5pS7N22PerSkUp+cZe1UC+0jeoEn7KtME/czLcU9NHklVVPGaJF3VU
         Hs8g==
X-Gm-Message-State: AB4q+uFUMiAS82vq/8dVJXcFy2vnlk3CDzTLN3r3tDZHX8AA0rr6eIGC
	svvAUjEBb1IojBVhiyaz/DEbEDfuLe1Al0uYISCn2caKh+KnHLipVK0ydBAQKNHK
X-Gm-Gg: AZFdTZfVpja3UttqSs7PsiU0POyaRgwMgmptXHtcnzVXSaBAKlrTxUMQcgtlQxrsvjs
	W6ZuG6lFMQ+nMJKFiVWVS8wnP+TSSi8Gw6zZdTLvdPT1DwSuy7JQCPw8EqJeek9p4z2jPF1V866
	wBM3cadaU5i4Ij2rYGtdFJE6p9CK0gO3eIL+cr9hlchFwqCaJlwsUtqfZ7nbHRB+bG46nF6EVia
	JabJRj3m2XkP8H95u+8tqSO/+RMCZD8JYLELwDib9pwupvjbOCggaD1f2kNFJ0s5to5AoLtj3j3
	yR1TGQXA3fjyiVfVt0RGKiYSih4BGB7Zw/deymiVQzfYNifLnUTr07xYFwIrDyzV46Zjza2cDur
	vR5MHMBk6hGiNhnYAa0x3PcCjbv8hHOFiPx9LZt+vD7ausEiQO/v89inZ1G4BWQIXmLMKQZdrMn
	Ovg7tACE11m3SpL97RvFztTDSKh0SXCgYhDN16xMdfascZ2FyMuqnMnXgzaqDbthsRV28TkcRgR
	HrIYHuSXf5XdR5KRpEYBJeHS9aunSyWo+pFo8bQZ241nQ2V1k1Kj+o22lFXTE/d2xYwqLJYNQA/
	YUImNMRSsctmfsD02YNZxnPOUG8oLqTaTaLtfhuWKsts47SrMYWg4Vsw2ypTiICGxX+nPz7tgK3
	+1f9bWrufLnLiq0ed5k6HP3tJSUrc7itfdbOvqSterRkSDa2IskmEipNMBrufvJrtOaoSK27+SE
	oxN3Szzimo76LN
X-Received: by 2002:a05:6000:18a7:b0:4e3:212b:2031 with SMTP id ffacd0b85a97d-4eff7a226demr22095719f8f.10.1798147554224;
        Thu, 24 Dec 2026 13:25:54 -0800 (PST)
Return-Path: <nazimberkane97@gmail.com>
Received: from nazim ([78.243.48.88])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm34342007f8f.38.2026.12.24.13.25.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:25:53 -0800 (PST)
From: Nazim Berkane <nazimberkane97@gmail.com>
To: docs@lists.yoctoproject.org
Cc: Nazim Berkane <nazimberkane97@gmail.com>
Subject: [PATCH] brief-yoctoprojectqs: fix path to init-build-env
Date: Thu, 24 Dec 2026 22:25:37 +0100
Message-ID: <20261224212537.17199-1-nazimberkane97@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Thu, 24 Dec 2026 21:25:59 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10997
Content-Type: text/plain; charset="utf-8"

Following the Quick Build steps, bitbake-setup creates the build
directory under bitbake-builds/, so the source command fails when
run as "source poky-master/build/init-build-env" from the current
directory.

Add the bitbake-builds/ prefix so the command works as written.

Tested on Arch Linux with bitbake-setup 2.19.0.

Signed-off-by: Nazim Berkane <nazimberkane97@gmail.com>
---
 documentation/brief-yoctoprojectqs/index.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/documentation/brief-yoctoprojectqs/index.rst b/documentation/brief-yoctoprojectqs/index.rst
index 275d2432c..c813b5b02 100644
--- a/documentation/brief-yoctoprojectqs/index.rst
+++ b/documentation/brief-yoctoprojectqs/index.rst
@@ -253,7 +253,7 @@ an entire Linux distribution, including the toolchain, from source.
 
     .. code-block:: console
 
-       $ source poky-master/build/init-build-env
+       $ source bitbake-builds/poky-master/build/init-build-env
        Poky reference distro build
 
 #.  **Examine Your Current Configuration:** When you set up the build
-- 
2.56.1

