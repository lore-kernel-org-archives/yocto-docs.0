Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.72052.1797935881355919550
 for <docs@lists.yoctoproject.org>;
 Tue, 22 Dec 2026 02:38:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=dCUI8IqJ;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 8BB391A1BAA
	for <docs@lists.yoctoproject.org>; Tue, 22 Dec 2026 10:37:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 61FF6602E5
	for <docs@lists.yoctoproject.org>; Tue, 22 Dec 2026 10:37:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B2E05103C1A89;
	Tue, 22 Dec 2026 11:37:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797935879; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=26xy8YT7RV33WHdvUgNqQAjPwBXfhqUdGM4VBAzOnxU=;
	b=dCUI8IqJ5DqNI67Nx+vkgura3qbeQnm7OaRAol1R4rr3AW+8/D1dI1pppVzFt9BqhMwWfX
	HyzTCfNU7sXMq+laMKZpwVr717diLMHQ6VGDSzMyPrzscHRNzqIR03AwNX92gywcwmOzJp
	62Lk5Iuy2ryXPodztx3/zZFEZ4/86N7Zuw9Lmayc1d45fCigkC8Fp6o2z2q3YZnx4gF+id
	tOAcDviS6gNnDCw2A/vjwsBd6FAvdTDusA3yhBSKTN5AxiL+iyIsuQAeR6cvJ1OTJweGeA
	ginf8n7nHn2CLnFUxd3gIAJ1aqSUxTr/ztgXSsCv8p9lKW5SEL9y/Po2wzN1eQ==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Tue, 22 Dec 2026 11:37:49 +0100
Subject: [PATCH v2 1/5] conf.py: enable the sphinx-tags extension
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-tags-v2-1-b3ed6dc62604@bootlin.com>
References: <20261222-tags-v2-0-b3ed6dc62604@bootlin.com>
In-Reply-To: <20261222-tags-v2-0-b3ed6dc62604@bootlin.com>
To: docs@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3594;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=6rXQOmkn+R9yPUOrd7pnd43oFG6RBbZ+26MyweerZk8=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrKlMASmAZ5f+GPUlCyWM6EfiQfGz8pjf+GapPN
 4xWX3rjbXWJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaypTAAAKCRDRgEFAKaOo
 NiMbD/42/EajkIeYarvK10OsISaxLoZ38o8u2u7tapP2ErI9hVO4Njdj4/TbwghJFlKsFQDhVr+
 SwTAV4sa+Kd/Phf7FDv9YQ0st0rn4cORAqqZ3aJFLJf2BVQL+sCIfnS+mmXlDwLFNcDrq65Dtik
 6zYAZLQT6/PITS4r+HE8CwP4ZsHUhN/ACHK++f+qN5usDajKFeePzqgsczPolIa9wKXIMu9Q4+k
 WBVjPNN59pswnUFtwmQ4+zn/c0SMWHTEFHs++fi7nZ28CJ+ji1HPIsPizyWl4wtN2HlaazhbNNG
 d9hA5tNmg1goxcASv2sHhgB7bJ7R7yH9c0248B3kR+APLLoTVmfit7gmHYyoxehHaFU3VrrhNmZ
 tSmJFYYPulSCJ9L2DzYDwdgEvU7WaooO/ZeIgC4KKklSvchOEnxqnL5GpAk8yDIWjr13CFqk/aR
 6y6OYJ2wjIc292YBCy1QkS5GrzObIDFWhInvIJ3azGnIKWiBjOHecOU02cs1fhJ986yuw0chq7c
 RcwzGItexQofjpZuBAYwUC76izzYotE6nyLRdwbBSeI71LWEZdTdjpGiEIdZb4E0Ovn7VEN5aLO
 BojEe2cPdx7aY1EzpcuIZp368BCkuMoXNULEd+QCWN6mXNVemRSgK2B3HmKi0ug1wQ1HXV6/TGP
 wCvfN5b0v5yiW9Q==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Tue, 22 Dec 2026 10:38:06 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10988

The sphinx-tags extension can be used to add tags to document, which
then creates a section of the documentation with a list of tags which
group documents. This should help users finding the different documents
across the Yocto Project documentation which fall under a common
category.

With the sphinx-tags extension also comes sphinx-design, which
sphinx-tags uses to generate CSS badges. The sphinx-design does not need
to be explicitly enabled in conf.py, though.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 documentation/.gitignore                               | 1 +
 documentation/Makefile                                 | 2 +-
 documentation/Pipfile                                  | 2 ++
 documentation/conf.py                                  | 8 ++++++++
 documentation/tools/host_packages_scripts/pip3_docs.sh | 2 +-
 5 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/documentation/.gitignore b/documentation/.gitignore
index d6d020efb..84d82f45d 100644
--- a/documentation/.gitignore
+++ b/documentation/.gitignore
@@ -1,5 +1,6 @@
 sphinx/__pycache__
 _build/
+_tags/
 Pipfile.lock
 poky.yaml
 sphinx-static/switchers.js
diff --git a/documentation/Makefile b/documentation/Makefile
index 2df23ebf4..f165e36c2 100644
--- a/documentation/Makefile
+++ b/documentation/Makefile
@@ -33,7 +33,7 @@ publish: Makefile checks epub latexpdf html singlehtml
 	sed -i -e 's@index.html#@singleindex.html#@g' $(BUILDDIR)/$(DESTDIR)/singleindex.html
 
 clean:
-	@rm -rf $(BUILDDIR) poky.yaml sphinx-static/switchers.js releases.rst releases.json
+	@rm -rf $(BUILDDIR) _tags/ poky.yaml sphinx-static/switchers.js releases.rst releases.json
 
 checks:
 	$(SOURCEDIR)/tools/check-glossaries --docs-dir $(SOURCEDIR)
diff --git a/documentation/Pipfile b/documentation/Pipfile
index f415cbf3f..c857d9940 100644
--- a/documentation/Pipfile
+++ b/documentation/Pipfile
@@ -12,6 +12,8 @@ sphinx = "*"
 sphinx-rtd-theme = "*"
 pyyaml = "*"
 sphinx-copybutton = "*"
+sphinx-design = "*"
+sphinx-tags = "*"
 # SVG to PNG only supported since 2.0.0
 sphinxcontrib-svg2pdfconverter = ">=2.0.0"
 
diff --git a/documentation/conf.py b/documentation/conf.py
index 6ce3ed8e9..a17ce9cf9 100644
--- a/documentation/conf.py
+++ b/documentation/conf.py
@@ -77,6 +77,7 @@ extensions = [
     'sphinx.ext.extlinks',
     'sphinx.ext.intersphinx',
     'sphinx_copybutton',
+    'sphinx_tags',
     'sphinxcontrib.rsvgconverter',
     'yocto-vars',
     'wks-lexer',
@@ -298,3 +299,10 @@ copybutton_prompt_is_regexp = True
 copybutton_only_copy_prompt_lines = True
 copybutton_remove_prompts = True
 copybutton_line_continuation_character = "\\"
+
+# -- sphinx_tags configuration -----------------------------------------------
+
+tags_create_tags = True
+tags_page_title = "Tag"
+tags_page_header = "Document(s) with this tag"
+tags_create_badges = True
diff --git a/documentation/tools/host_packages_scripts/pip3_docs.sh b/documentation/tools/host_packages_scripts/pip3_docs.sh
index 852845783..2a67f0d18 100644
--- a/documentation/tools/host_packages_scripts/pip3_docs.sh
+++ b/documentation/tools/host_packages_scripts/pip3_docs.sh
@@ -1,3 +1,3 @@
 python3 -m venv --clear ./yocto-docs-venv
 . ./yocto-docs-venv/bin/activate
-python3 -m pip install sphinx sphinx_rtd_theme pyyaml sphinx-copybutton 'sphinxcontrib-svg2pdfconverter>=2.0.0'
+python3 -m pip install sphinx sphinx_rtd_theme pyyaml sphinx-copybutton sphinx-design sphinx-tags 'sphinxcontrib-svg2pdfconverter>=2.0.0'

-- 
2.56.0

