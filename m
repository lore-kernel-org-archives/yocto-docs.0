Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12330.1796869214768158066
 for <docs@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 18:20:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=cVcREMx4;
 spf=pass (domain: gmail.com, ip: 209.85.219.42, mailfrom: twoerner@gmail.com)
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921cf98f9e4so723146d6.3
        for <docs@lists.yoctoproject.org>; Wed, 09 Dec 2026 18:20:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869214; x=1797474014; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rsodz73mpxAETYfxODFpG1lN61jgGri6XdlHUJB/YJE=;
        b=cVcREMx4WFLAWO/pJXP/FPq1hBFLOmUm4BIsFJMnEilLv7tb27LFcbNMPRx6l5DLKU
         CNVVqValxw5BWJDJedmnigcti2Rij3GJcUjU8dgUo0Xw3NgtS7CMjKFNypjQUr9T/NT9
         DJAmpkGC5DQsSD7KO3Qi1qFnkdBb0PHP4rkzUDlkeoxVGEPr5hBec9CR50hoDaeZRLRx
         N0UclbO4lNoE6a6cu4CqjBQfFP+n4BKW5SjgSaTN2hEeQygAre207L5sn2Xlovow71hk
         ihWyFQynSz52FpX5Vv7ELVV0fS+9YFKP0Sue6wOOKTa5by4VBQTC+8TPRpydqGfT+V+/
         DcAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869214; x=1797474014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rsodz73mpxAETYfxODFpG1lN61jgGri6XdlHUJB/YJE=;
        b=qBKjqG84DKIfbGZ8473zN2HRx7ViZKck2FGuoM02APOSyN8Fa9+AUwk072JBFU4tUh
         5sKyyprhr5Z+FTs63KRes1lnB4mT65VR2UQXPgA7+MrDad8RHbBkf5PVCcwUorbH+gcK
         l6MdRrH/FIRUNhjzy7R8U4WkcQF3FtBJI7D4GRQM7yR19wvENv6KkzprvgGi8EmCHR8g
         it0RqBwKSCeaC91i/gOSLp2XCZzcx1JQfSNoXrB7oDsxFp1Umio6mGpnFao0Ju4UdtpC
         RYF2UCEnvxi1php5QbQf4kfknRbipTSZW/F2vZ/9PwbLRcqlLhVsB5I2WtY6+pB+bDVw
         rDLw==
X-Gm-Message-State: APuU4Z/LXmRGIV9xXOfgr8vxd1UbSDpNjAE2qHeusIii1bTUcrJP9BYx
	cpw8swjoN7apWs0EKrz3hzabTNlz2KYLKjOScguVUyxYpgPkfFtq0Z17cV2B1A==
X-Gm-Gg: AZFdTZfmjGSzwFwUsYgixmncHewvO8SIg/sc8mfWu5EN5D5imtrFWvIKte9Z3F9xZST
	/6JMeo0nsHMMzm706GGf6Hj9Xcnr26/uoj55Ti5DAbehSAmwvfWUAlV+oTllu0PcWx+LpiOAEPb
	U4SJX95orDIGirpc/h16raSps1a1sGpgvJ2HsGPNcTh9KvW1SDUNZNljClgmxpQW/mWw6SN+Y2x
	Fdg75cel/qP8Jeussfzhj0/AjIO4Vq6d11YouQdayOqByMpd7t/S6DIFHb29KtihfkzIC0nJzzX
	pljQmHAPK34Y63iavxXP1ktyIkqKVlsX2vwrdad+HbQ2CVMCwm+KlwEuPVvqqlLeL0qwdEuSPra
	2gw2sFxQTQ8S1+Md+PWYshUXvYay4zo15wBG8nWY+703OMDx39Zlv0NIeQ58CScsnxtmWweZ3fV
	KViqySjyQqojovZx7DZZYx40TcTjiFjTvT265vaCfH4Sq1QXgZHc8cWqROKwqVrsbY8CeBgOsAf
	9mrxtP/+M+Nmpj9tkhO5F/qescqJ1NoausNR6Sl/u4933okMszBL64AI/TUnl/rlG+/7AXLfok4
	XNJMI6TyVnP02vE8IwcmdONGjd4TlaBvNJz+YmvejG6G3Jkqk97tYy3KB+uaTw6ZDXUa1edisJe
	57rc74IO+ToTie8yVOht3eAlFfdx3sV8=
X-Received: by 2002:a05:622a:4007:b0:55e:2d5e:8fe3 with SMTP id d75a77b69052e-55e7da2538emr63867801cf.40.1796869213596;
        Wed, 09 Dec 2026 18:20:13 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c31570f4sm31500196d6.23.2026.12.09.18.20.12
        for <docs@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:20:12 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: docs@lists.yoctoproject.org
Subject: [PATCH v2 04/18] bsp-manual: state the language of the blocks that are not BitBake
Date: Wed,  9 Dec 2026 21:19:40 -0500
Message-ID: <20261210021957.659483-5-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
In-Reply-To: <20261210021957.659483-1-twoerner@gmail.com>
References: <20261210021957.659483-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Thu, 10 Dec 2026 02:20:18 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10938
Content-Type: text/plain; charset="utf-8"

The manuals are moving to a default of bitbake for code blocks, so a
BitBake block needs no language and every other block needs one. This
gives the blocks in this manual that are not BitBake their language.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
changes in v2:
- no change
---
 documentation/bsp-manual/bsp.rst | 80 ++++++++++++++++++++++++--------
 1 file changed, 60 insertions(+), 20 deletions(-)

diff --git a/documentation/bsp-manual/bsp.rst b/documentation/bsp-manual/bsp.rst
index 372f6ea1a882..38afab5a0e9e 100644
--- a/documentation/bsp-manual/bsp.rst
+++ b/documentation/bsp-manual/bsp.rst
@@ -26,7 +26,9 @@ A BSP consists of a file structure inside a base directory.
 Collectively, you can think of the base directory, its file structure,
 and the contents as a BSP layer. Although not a strict requirement, BSP
 layers in the Yocto Project use the following well-established naming
-convention::
+convention:
+
+.. code-block:: text
 
    meta-bsp_root_name
 
@@ -58,7 +60,9 @@ Each repository is a BSP layer supported by the Yocto Project (e.g.
 ``meta-raspberrypi`` and ``meta-intel``). Each of these layers is a
 repository unto itself and clicking on the layer name displays two URLs
 from which you can clone the layer's repository to your local system.
-Here is an example that clones the Raspberry Pi BSP layer::
+Here is an example that clones the Raspberry Pi BSP layer:
+
+.. code-block:: console
 
    $ git clone https://git.yoctoproject.org/meta-raspberrypi
 
@@ -173,7 +177,9 @@ section.
    #. *Navigate to Your Source Directory:* Typically, you set up the
       ``meta-intel`` Git repository next to the other layers in your build.
 
-   #. *Clone the Layer:* ::
+   #. *Clone the Layer:*
+
+      .. code-block:: console
 
          $ git clone https://git.yoctoproject.org/meta-intel.git
          Cloning into 'meta-intel'...
@@ -186,7 +192,9 @@ section.
 
    #. *Check Out the Proper Branch:* The branch you check out for
       ``meta-intel`` must match the same branch you are using for the
-      Yocto Project release (e.g. ``&DISTRO_NAME_NO_CAP;``)::
+      Yocto Project release (e.g. ``&DISTRO_NAME_NO_CAP;``):
+
+      .. code-block:: console
 
          $ cd meta-intel
          $ git checkout -b &DISTRO_NAME_NO_CAP; remotes/origin/&DISTRO_NAME_NO_CAP;
@@ -206,7 +214,9 @@ section.
    The process is identical to the process used for the ``meta-intel``
    layer except for the layer's name. For example, if you determine that
    your hardware most closely matches the ``meta-raspberrypi``, clone
-   that layer::
+   that layer:
+
+   .. code-block:: console
 
       $ git clone https://git.yoctoproject.org/meta-raspberrypi
       Cloning into 'meta-raspberrypi'...
@@ -220,7 +230,9 @@ section.
 #. *Initialize the Build Environment:* While in the :term:`Source Directory`,
    run the :ref:`structure-core-script` environment setup
    script located in :term:`OpenEmbedded-Core (OE-Core)` to define the OpenEmbedded
-   build environment on your build host. ::
+   build environment on your build host.
+
+   .. code-block:: console
 
       $ source layers/openembedded-core/oe-init-build-env
 
@@ -267,7 +279,9 @@ Project. For that list of requirements, see the
 
 Below is the typical directory structure for a BSP layer. While this
 basic form represents the standard, realize that the actual layout for
-individual BSPs could differ. ::
+individual BSPs could differ.
+
+.. code-block:: text
 
    meta-bsp_root_name/
    meta-bsp_root_name/bsp_license_file
@@ -445,7 +459,9 @@ The following sections describe each part of the proposed BSP format.
 License Files
 -------------
 
-You can find these files in the BSP Layer at::
+You can find these files in the BSP Layer at:
+
+.. code-block:: text
 
    meta-bsp_root_name/bsp_license_file
 
@@ -463,7 +479,9 @@ section in the Yocto Project Development Tasks Manual.
 README File
 -----------
 
-You can find this file in the BSP Layer at::
+You can find this file in the BSP Layer at:
+
+.. code-block:: text
 
    meta-bsp_root_name/README
 
@@ -478,7 +496,9 @@ name of the BSP maintainer with his or her contact information.
 README.sources File
 -------------------
 
-You can find this file in the BSP Layer at::
+You can find this file in the BSP Layer at:
+
+.. code-block:: text
 
    meta-bsp_root_name/README.sources
 
@@ -497,7 +517,9 @@ used to generate the images that ship with the BSP.
 Pre-built User Binaries
 -----------------------
 
-You can find these files in the BSP Layer at::
+You can find these files in the BSP Layer at:
+
+.. code-block:: text
 
    meta-bsp_root_name/binary/bootable_images
 
@@ -520,7 +542,9 @@ information on the Metadata.
 Layer Configuration File
 ------------------------
 
-You can find this file in the BSP Layer at::
+You can find this file in the BSP Layer at:
+
+.. code-block:: text
 
    meta-bsp_root_name/conf/layer.conf
 
@@ -532,7 +556,9 @@ more information.
 Hardware Configuration Options
 ------------------------------
 
-You can find these files in the BSP Layer at::
+You can find these files in the BSP Layer at:
+
+.. code-block:: text
 
    meta-bsp_root_name/conf/machine/*.conf
 
@@ -570,7 +596,9 @@ configuration file. For example, the Raspberry Pi BSP
 Miscellaneous BSP-Specific Recipe Files
 ---------------------------------------
 
-You can find these files in the BSP Layer at::
+You can find these files in the BSP Layer at:
+
+.. code-block:: text
 
    meta-bsp_root_name/recipes-bsp/*
 
@@ -580,7 +608,9 @@ Raspberry Pi BSP, there is the ``formfactor_%.bbappend`` file, which
 is an append file used to augment the recipe that starts the build.
 Furthermore, there are machine-specific settings used during the build
 that are defined by the ``machconfig`` file further down in the
-directory. Here is the ``machconfig`` file for the Raspberry Pi BSP::
+directory. Here is the ``machconfig`` file for the Raspberry Pi BSP:
+
+.. code-block:: shell
 
    HAVE_TOUCHSCREEN=0
    HAVE_KEYBOARD=1
@@ -600,7 +630,9 @@ directory. Here is the ``machconfig`` file for the Raspberry Pi BSP::
 Display Support Files
 ---------------------
 
-You can find these files in the BSP Layer at::
+You can find these files in the BSP Layer at:
+
+.. code-block:: text
 
    meta-bsp_root_name/recipes-graphics/*
 
@@ -611,7 +643,9 @@ to support a display are kept here.
 Linux Kernel Configuration
 --------------------------
 
-You can find these files in the BSP Layer at::
+You can find these files in the BSP Layer at:
+
+.. code-block:: text
 
    meta-bsp_root_name/recipes-kernel/linux/linux*.bbappend
    meta-bsp_root_name/recipes-kernel/linux/*.bb
@@ -655,7 +689,9 @@ in the Yocto Project Linux Kernel Development Manual.
 An alternate scenario is when you create your own kernel recipe for the
 BSP. A good example of this is the Raspberry Pi BSP. If you examine the
 ``recipes-kernel/linux`` directory in that layer you see the following
-Raspberry Pi-specific recipes and associated files::
+Raspberry Pi-specific recipes and associated files:
+
+.. code-block:: text
 
    files/
    linux-raspberrypi_6.12.bb
@@ -995,14 +1031,18 @@ also supports several other machines:
    directory.
 
 #. Create and place the new ``interfaces`` configuration file in the
-   BSP's layer here::
+   BSP's layer here:
+
+   .. code-block:: text
 
       meta-xyz/recipes-core/init-ifupdown/files/xyz-machine-one/interfaces
 
    .. note::
 
       If the ``meta-xyz`` layer did not support multiple machines, you would place
-      the interfaces configuration file in the layer here::
+      the interfaces configuration file in the layer here:
+
+      .. code-block:: text
 
          meta-xyz/recipes-core/init-ifupdown/files/interfaces
 
-- 
2.50.0.173.g8b6f19ccfc3a

