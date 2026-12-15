Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5543.1797368511478419383
 for <docs@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 13:01:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fvlSAxdw;
 spf=pass (domain: gmail.com, ip: 209.85.208.176, mailfrom: maxin.john@gmail.com)
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b2069b8551so12244331fa.1
        for <docs@lists.yoctoproject.org>; Tue, 15 Dec 2026 13:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797368510; x=1797973310; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pHXUcWXwnFvNlVS/Hqo8Il1SmiF8iKN/U4yNIEe9ISg=;
        b=fvlSAxdwa7RkLehhOUE4RIlztHhgWBKGYtV6RAI7ASjAEpHtF7VNcei9pTAe/32/bB
         +7XHEMQRp9uqZXTwV1CX9J1lyAJBQuO2L9Qbsrmi+cfzadzkf3ofgHGCd5sMVsPvYKA4
         GOHqJNcWY4pF150JHur8VqC9ptfw3ggmuNRJmvUnQhaEYyQodp5WjdYc0AdiA5UWPtzx
         jRCF9bJub/lkxM8F8wq7uY7YGn+Zo/mCfNlRKJVAX8IiUIM9NLRwTSg9DW8EHC8GQIR9
         IPwT24qsRUwJk0C2j50F8rSsMiizmFzBsga9qsSjHb0ZHbzCrxjQO0z0U0mJ95RzwaVe
         EL3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368510; x=1797973310;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pHXUcWXwnFvNlVS/Hqo8Il1SmiF8iKN/U4yNIEe9ISg=;
        b=wPE7HxVJtxLh2fmHZj427aUBXyZM3nX0urnT6UzqtSVYn2BolRUViZ+0D9V0yztBXd
         rgn299g3RbPDjOF+CddR5xam0zx3ZPEw5h8MmK+pgeoOG2dpP8EqMit6ScqFj7uBhlme
         9oCRRV6LfqIRNJftHkkMFHvqk6mevqTKYNFPC/cpEfacNSyi53opm1PWnAmxLDVA8cEm
         gta1hgPRbzLWDP4Km8Kf4igSGRg8lMqn/LIeZMwrTORQvx/ywXLcIRo47HBSCwQno7VT
         w2K+L5AOO+ehpAcOckSVx9fhcOBIMs21uQLi5kL7YH2mmJ3Dz8rvyy+YNDHA7WYjlIDy
         zpRQ==
X-Gm-Message-State: AB4q+uHJbBebzvUnfteEa6EeOYkuC70J1QtMyt02BaZI5o8jRUi7rDh1
	pyP4FOHGrfA9DRk2P+8weT3ML6Ch+C7G2e3AoBD7TTDYs5HnhmHsbHCUN2x7eg==
X-Gm-Gg: AZFdTZdl2B6jLs4nI8BoedyIRzNG+yJV4ARJ8F4pvLLME+vfIMgdx5xvmAcKJeJ31qT
	03JOg1T/fsqeEapSZet0+cPYcyyCMeZVINIJGOozNo1VzzgtlHBQSzE8N4Q433g/+tHw57PxAko
	QFiUtOq0IrzLSesRxDNgHsABisDy7VXcqAwlnaTuZ7dqXWJMSMt2z12Dxziuk6zKn4lB2qjl0rO
	AfiRuAiDjzcMYT/yjbVXYM+jgZZuWvGxSjzLHi1UF65/B5ZDRLoqftqh79+GmK9bGEK+iD3EJtx
	07M17P2QLEa5WWeLLxvSAJ1pcjnXY+UstgmesdncXB18VPeWkN4S2mtOEFKh9bO9kRw7/XWAs9o
	Pu4kofi84r2PE8jVdOR11kwJkVyAHQthrVM4/O3A1kGewTiqf7r/ScDq/LhwXBP2Bz11x6pTTZc
	0oUH1U/IRUg7u+oSU7e+jYC0C3s8djEWXnyMxB2Mbl/xj6twSfF7VHZGRUs81g2TJtlOgSGcIec
	ahXPNOsh4LGItqe/RJVAZy0C/JlNaQTJdXUnZjKw5B8n346Vm0Q0/QsQJSfkQyeTIjGDUmnW1HC
	vrWi4la9OWhQwZ+f5wrUspmF+cIv+Gyl7OTEp1oi2AiEbweTADhxmurWFM5OoyN8AyC4ncBsvhS
	E6UwG+JwVDRYCIi0WvRtKYWc=
X-Received: by 2002:ac2:4f16:0:b0:5c3:9eb6:2c62 with SMTP id 2adb3069b0e04-5c54ba41929mr166379e87.0.1797368509694;
        Tue, 15 Dec 2026 13:01:49 -0800 (PST)
Return-Path: <maxin.john@gmail.com>
Received: from Thor.lan (nb6bp2luucgh1ubvhqb-1.v6.elisa-laajakaista.fi. [2001:99a:a58:9b00:9119:221d:45f0:de83])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2a25sm718320e87.13.2026.12.15.13.01.48
        for <docs@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:01:48 -0800 (PST)
From: "Maxin B. John" <maxin.john@gmail.com>
To: docs@lists.yoctoproject.org
Subject: [PATCH 4/4] ref-manual: classes: remove sdl bbclass
Date: Tue, 15 Dec 2026 23:01:42 +0200
Message-ID: <20261215210142.206160-5-maxin.john@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215210142.206160-1-maxin.john@gmail.com>
References: <20261215210142.206160-1-maxin.john@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Tue, 15 Dec 2026 21:01:54 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10968
Content-Type: text/plain; charset="utf-8"

The sdl.bbclass class was removed from oe-core in commit
b2a75aad67 ("classes/sdl: remove pointless class").

Remove its documentation from the reference manual.

Signed-off-by: Maxin B. John <maxin.john@gmail.com>
---
 documentation/ref-manual/classes.rst | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/documentation/ref-manual/classes.rst b/documentation/ref-manual/classes.rst
index bd1d75514d68..072523f8d3e7 100644
--- a/documentation/ref-manual/classes.rst
+++ b/documentation/ref-manual/classes.rst
@@ -2754,14 +2754,6 @@ that uses the SCons build system. You can use the :term:`EXTRA_OESCONS`
 variable to specify additional configuration options you want to pass SCons
 command line.
 
-.. _ref-classes-sdl:
-
-``sdl``
-=======
-
-The :ref:`ref-classes-sdl` class supports recipes that need to build software that uses
-the Simple DirectMedia Layer (SDL) library.
-
 .. _ref-classes-python_setuptools_build_meta:
 
 ``python_setuptools_build_meta``
-- 
2.47.3

