Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5542.1797368509649826395
 for <docs@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 13:01:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Mn2fIIhh;
 spf=pass (domain: gmail.com, ip: 209.85.208.177, mailfrom: maxin.john@gmail.com)
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b03815c0f9so12052201fa.2
        for <docs@lists.yoctoproject.org>; Tue, 15 Dec 2026 13:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797368508; x=1797973308; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XC5539+YRJH9dRLlkWz4H1Kj02e1W4+skZUKeHVFCmc=;
        b=Mn2fIIhhhluMLOmfEwO87yiFVlKmwmnCH7s5kAA81vI+VNBcmQ0BslQT5llS+MpcSF
         k3jwlVCX36qNjmmJrGnnMEB/n+Tas37o3LVXgjic22loeMgAfYY1VAGEsulyuvW113zK
         q/+12jDmy4qkKJTaCB9wIrIilQicahAe8IFPLckdXSt+i1zUOOgEtwACAZio0mg8zYV8
         nFpPwRAD6IJPfvQK1z1POuH4KvZSqjVUAgKOZCo85kWIINCZz/FhVeZCFC0GzXqTSS1i
         TUTwSs+CtKncj1mWs67xVrsyrlXjKiE60c2wkQfWw1tncaf28sny5l8RSdn1PlyHwhfR
         GiZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368508; x=1797973308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XC5539+YRJH9dRLlkWz4H1Kj02e1W4+skZUKeHVFCmc=;
        b=Lkl7GZguTbWw0MyGuTiioQl8eRJ4bsJD2cAp5LXL7JmJG9WFgb72cZY902fnOIJbVa
         MLutLOQSdM8xRHA+mk1H76S+LIak3eqLlT9QwtpYlA2VzPqImpksrj9Gc6gPzNTyatW6
         ZgUOWBknFSoIF9HgG8j+KV2oQhJumORUonRVoJ47637+FazZqUM7ftl8sGvG5gGZSjXu
         QApmg4BP0vwmKvd3RvXYyhWSYTWFagCcHffS8NBxwRYw7iShJ3+wb9I+Yi6bTZ/XIA6/
         13Hr3PFS9BT66ngNw8N8t5uLTpa7xHAsJIpta/zfJ28UuXjP0IBw28LGJ2UC/jBhf2lB
         UlRA==
X-Gm-Message-State: AB4q+uEIQQHGektHsZvjGf12yJgqQVCNYGZ2ExdQdz7fp6rg4V8zm8Xc
	P32VxObSdbm68upnAk/JGhV7TCaMFpm3U43r5Dqb/sV9rWtjN1bBlu47a5G/yQ==
X-Gm-Gg: AZFdTZfCTRBg7vZe21GmayZfLGmUV0ZmycpJi8E/fmWXo153CPYEFRqOSgYEzKZGx9C
	nx3mP/h9WIACRCO+VA7AhsZcv1AoINccLY0OSOdQxOJuA3y9NtcUoI4WMa7T1N0QORu4zxrHxVv
	0AshEPZm/5D1A2HU3Obnj4r+nAZKdAB+rPlP+7xsgzMIfOFC0GYuFBsykS3QbJvM+XJzCQowgMP
	kSyjzh92VuuRLlu+GMPU5P7stFjlp5NLFNRESFsLj8Iwt8YA+ti8luyfM8b0WAsTZB+cl5kMbEn
	F9Mqgrh/GaDm1UD20tiSHB0iL2eWMyGtQRYhbLTJe71es922LqWjbugDpww2Ai8Nqo4PhFAWjAD
	8FJEaFq4utuHaUf5O4orhmBNU2bY+jSEntab6iLNss4NofjUTtbGPvhPCmHcx/8/o8V9KbXilRN
	BQRcs0jDbLrSrnBKdEkDZV20hnMkYIQPmdZ1Uh6acinT9XFyE+c0EaRe0gQQvtESaoAhediMjBO
	0etqodVCwB2ne2GuG+l5WDlvusGwtQkUwDGA9bbJmuo50WyCYcFuQtskUZ6D/XtiW26DT267e+C
	VHroMR9y+3kiBJq9sqbj8Eveulty8c/0jKjTKWLcesWQSvMoesfg7HHW6Fa7zTFNnHs/KE7yQ7G
	/8M0oVUTIwKrTVTGYqxy2/mWwj84fs7BV4b+vVm/B13ivkg==
X-Received: by 2002:a05:6512:a50f:b0:5c3:9ff8:3eb4 with SMTP id 2adb3069b0e04-5c54bfdb41cmr116997e87.41.1797368507887;
        Tue, 15 Dec 2026 13:01:47 -0800 (PST)
Return-Path: <maxin.john@gmail.com>
Received: from Thor.lan (nb6bp2luucgh1ubvhqb-1.v6.elisa-laajakaista.fi. [2001:99a:a58:9b00:9119:221d:45f0:de83])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2a25sm718320e87.13.2026.12.15.13.01.47
        for <docs@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:01:47 -0800 (PST)
From: "Maxin B. John" <maxin.john@gmail.com>
To: docs@lists.yoctoproject.org
Subject: [PATCH 3/4] ref-manual: classes: remove gzipnative bbclass
Date: Tue, 15 Dec 2026 23:01:41 +0200
Message-ID: <20261215210142.206160-4-maxin.john@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215210142.206160-1-maxin.john@gmail.com>
References: <20261215210142.206160-1-maxin.john@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Tue, 15 Dec 2026 21:01:55 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10967
Content-Type: text/plain; charset="utf-8"

The gzipnative.bbclass class was removed from oe-core in commit
39865fdf36 ("gzip/pigz/expat/image: Simplify gzip-native/pigz-native").

Remove its corresponding documentation from the reference manual.

Signed-off-by: Maxin B. John <maxin.john@gmail.com>
---
 documentation/ref-manual/classes.rst | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/documentation/ref-manual/classes.rst b/documentation/ref-manual/classes.rst
index e1cc154347bb..bd1d75514d68 100644
--- a/documentation/ref-manual/classes.rst
+++ b/documentation/ref-manual/classes.rst
@@ -1099,15 +1099,6 @@ the main package, set
 :term:`GTKIMMODULES_PACKAGES` to specify
 the packages containing the modules.
 
-.. _ref-classes-gzipnative:
-
-``gzipnative``
-==============
-
-The :ref:`ref-classes-gzipnative` class enables the use of different native versions of
-``gzip`` and ``pigz`` rather than the versions of these tools from the
-build host.
-
 .. _ref-classes-image:
 
 ``image``
-- 
2.47.3

