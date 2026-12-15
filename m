Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5541.1797368508966594645
 for <docs@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 13:01:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=XupcAENg;
 spf=pass (domain: gmail.com, ip: 209.85.208.175, mailfrom: maxin.john@gmail.com)
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b03082c3d9so13524131fa.0
        for <docs@lists.yoctoproject.org>; Tue, 15 Dec 2026 13:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797368507; x=1797973307; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8TQ/StyBocdpO9WrRX2TsqliUcZyGWhCXHK1I38o6+c=;
        b=XupcAENgJUuHaCPadOBDAzRZUS9yYKoLoflyHLhqQBK4NT9Rz9f91cb7HKOL4aVpzD
         C2yAELmKxck+kvnVN+FQh3KFlJr03hbpc0e5/8og9ugdzFsB3sWJBih77KdatYunI1gn
         9xVmGGkvSI9NOf2EXRVS0kpZwTnlg5E3eiI9rL2OZ6RCoMm2z5NB5FgY14xnkbT8lQrx
         URS49Zgu27MY8JwivbFcqmDZhEtcb0FWyP+L7zias+wE2FRh5+VjGdXpI6cB+NmbIyTL
         yK9q+npKYjLrFAjcvjW1wxmgOm7R4k9ISjsdcnJbkzlYGoRP3BQowXpsiJxO9942e3zb
         4AhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368507; x=1797973307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8TQ/StyBocdpO9WrRX2TsqliUcZyGWhCXHK1I38o6+c=;
        b=n/sICtBD/n491zqHvc18YjmsPYEPuoqZL5vI61c5ImBZW2Sz/OE5aVEvYiWG05d2f/
         y5LIlmng9Ghl3mevVf14w8wZmnSnx3j9O1Gg/yrdV0ckCMQm2Pztqu60SDFH8VeWCqXf
         LYj/KVoAY/zWFahyUp3Dr+gnCJdpIthQARBem1btGcBuFNYTpXCFSgV1NvGJx9MW/9Hb
         Dw2AQLfk2Gq76F5rN4Zh5gBEi5kGH5MJcl/TflrYdV10Qzzv2KTNuEFJUkxRSC7nSScY
         OSyjufGux+Zr5h1Ch50QzZP4Qz1tBiYhh7cRNm9EmX9zmIbNYYNpe9a5BlTfRWYhUut+
         Pimw==
X-Gm-Message-State: AB4q+uHpW1V9+oyYrtFqpk/opaZmrT1b7vD3PNDWAm5Xq3GhprklRF92
	8rki4cModcl68360mFoAgIA6w/BsnUwFx3eaBokqpzAQ3ugytaBVULPbdr6auw==
X-Gm-Gg: AZFdTZcce4UGrVVtXhup+IF6n0jZBZMDfUkaUurSYEgVI9zTj8lwfpvMXn4rsC1Ei97
	eOMTJVGCAW54f4TBGDzRD/wjk+c4KvL+kggRtHmSXVEFP4pZXMuciHEIBpgZbsXRVt5FTO5ISeJ
	ExEhBFmSwnHKygjb4LlseXZ1qJbOV3qYx0bBpOt3XGsIFa+xOVDd4TUFIQtgF05U4JWQw9eremW
	EMAJbftzRW29o/7lan1HEkKmb3L7aZpSIR/CU5+UBvEndJbSbPh9oHlxW3MnHOnp06ebtIEcoDI
	Do1SnAnLtWbzr1wQAWNsdOTRznU5H8ioiko80LQ/lea0F/jZe2OMMvP+biZF9GVZpnFt2xb/twP
	BciVDY+NN5yZcE9mO9ZOgxaKYXvF6IHNkChOHbU06rWegp36ORBlX+kky+7R+k65IirBlaLkNa4
	bW8Uhwd0+kacboVtnosJTLjRXIfTQc6gLWcFoL6d0bYroH9Gcd8nU/fCrJlB9QDDv1vbMSD6jIU
	5wLQjFkwhtMSDYCgSsUi0v8OxZCSJSu70wEQZkahSrFJOBcaM26YokIlBeWn9AgaGPccK8FjFTV
	XDecChIbgU5HDq/msvirYiy1VDkaWOVb/sMc0liXfB719ZnR3HzWVQWcJTJHYvT2vsAZTYIIW+8
	pXj9YvkUwHKnMyo7PZK9n2u0=
X-Received: by 2002:a05:6512:a35a:b0:5bf:d93d:77ab with SMTP id 2adb3069b0e04-5c54c01becdmr98858e87.14.1797368506933;
        Tue, 15 Dec 2026 13:01:46 -0800 (PST)
Return-Path: <maxin.john@gmail.com>
Received: from Thor.lan (nb6bp2luucgh1ubvhqb-1.v6.elisa-laajakaista.fi. [2001:99a:a58:9b00:9119:221d:45f0:de83])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2a25sm718320e87.13.2026.12.15.13.01.46
        for <docs@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:01:46 -0800 (PST)
From: "Maxin B. John" <maxin.john@gmail.com>
To: docs@lists.yoctoproject.org
Subject: [PATCH 2/4] ref-manual: classes: remove prserv bbclass
Date: Tue, 15 Dec 2026 23:01:40 +0200
Message-ID: <20261215210142.206160-3-maxin.john@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215210142.206160-1-maxin.john@gmail.com>
References: <20261215210142.206160-1-maxin.john@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Tue, 15 Dec 2026 21:01:55 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10966
Content-Type: text/plain; charset="utf-8"

The prserv.bbclass class was removed from oe-core in commit
48d7823229 ("prserv.bbclass: remove it since it is null").

Remove its documentation from the reference manual.

Signed-off-by: Maxin B. John <maxin.john@gmail.com>
---
 documentation/ref-manual/classes.rst | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/documentation/ref-manual/classes.rst b/documentation/ref-manual/classes.rst
index 42daa6a3c93f..e1cc154347bb 100644
--- a/documentation/ref-manual/classes.rst
+++ b/documentation/ref-manual/classes.rst
@@ -2405,21 +2405,6 @@ The :ref:`ref-classes-primport` class provides functionality for importing
    This class is not intended to be used directly. Rather, it is enabled
    when using "``bitbake-prserv-tool import``".
 
-.. _ref-classes-prserv:
-
-``prserv``
-==========
-
-The :ref:`ref-classes-prserv` class provides functionality for using a :ref:`PR
-service <dev-manual/packages:working with a pr service>` in order to
-automatically manage the incrementing of the :term:`PR`
-variable for each recipe.
-
-This class is enabled by default because it is inherited by the
-:ref:`ref-classes-package` class. However, the OpenEmbedded
-build system will not enable the functionality of this class unless
-:term:`PRSERV_HOST` has been set.
-
 .. _ref-classes-ptest:
 
 ``ptest``
-- 
2.47.3

