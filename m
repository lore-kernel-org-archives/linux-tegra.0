Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756832;
	b=vth1SC7zweWH1RvRlJwZlc0PwewFIaA/YENzxvUnWbgHzao8fbQjCwC7UgoRrega7RzZ
	 vg3N/RV5cznjNn4I19rPpspD8zwyKbU+dYWvRZb0k5uaXWLAF+sysSyfj3deLdQCbxof5
	 tqxsFyvLFpXDrlftntuO5nGGW95ilFMNUVBd7SIy43+iGj/MGLZrLp3RiFcn4bxOq8iSU
	 MalBoiFw6QtjKvcnVSAZ+EJvtRxtujJ86TxxwxfZAJANuadoUNFFn/JFRjE4U36hLLQsL
	 n08argRAgVE0Rsnb9Iwwiny/iye9HfS1UcZ0Hpv4zNkJ3/cY0OBIuPhBfAg8+ClA9lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T69Xxn/hLgq5EFYhT0KrGQauNJ2yPpdWQZUxYUy8wwQ=;
	b=5qPwEjJydOU2ajy21P8qijnX9NJ5AE37kL8SjklnokJRX0ci8pfB6BkjALTcSmDQP0Cs
	 ppuecl3tJbgI+STsPl39XSi2x5HCXJYUUo1sbzJKofhrcSt6pv/DWPaPflaixeU/MMDVx
	 vrrajLO8mVDywT2k+9H1vdo6DyilEDp4/YjgHFTFNmasZ8bl8JGKvCfLqiJbc5jmnf7tg
	 D51EeCMiIPjfokIXS63/aOVkFkQlIJcC3Yyh36z+Il1Vi254EFbbraNOHqE5YirLieRK9
	 yop27G67XywY4APIujblA8vmKMIs4lS5u3EsCLeADGiChO3o0Ta1DpiFoxDISIZlK9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nAGjbgDN;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B2B606A696
	for <linux-tegra@vger.kernel.org>; Tue,  8 Dec 2026 19:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B2B606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nAGjbgDN
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5552751333so6503966b.3
        for <linux-tegra@vger.kernel.org>; Tue, 08 Dec 2026 11:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756830; x=1797361630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T69Xxn/hLgq5EFYhT0KrGQauNJ2yPpdWQZUxYUy8wwQ=;
        b=nAGjbgDNi1dUloptnFt0QomDVneOwzU2owffC9EuGMZnc4T/iNOziiXQQy0fgTa0tI
         0e3TIIjCZ4m5PACnu6CrKgtSBJf+K7rtjNW4L4dqp/XEQCAtMJWp9EAK4ZXAm/EF4P/3
         yz0UgnEMDExsuL0ohjeZ8U8wCJeXde6lthDi3WO+d7pHbz4De8JSkp0Ja4pIIttsBwlp
         MgmKqmbMSgDkTFgXgZTXOBQkIS4diSkYDf5ietsZg+4KM1L6HIuE3PsH/0nf7cBN52hR
         EJ6vVqcD9TbaH7BMOGY8qOy9geuHga0o11nVHmRVYaFV3ieQ8EW9NeRRPI3RvQr35+Ax
         wrlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756830; x=1797361630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T69Xxn/hLgq5EFYhT0KrGQauNJ2yPpdWQZUxYUy8wwQ=;
        b=ExHoo31VTXnu3DCDB1gfZ8fMVn2Tftm3xNXXsoo48iA44/EoGAtmcT7t+5EooYAF24
         pp//N4VUFuT/LyoCjH80m6XQZAKbX2mP5QauNtmqC2oI8zKZMIsv5pr0+plXDjiNILN8
         fwkmLaizsNohNrmTDJwn6TuEJW84LY2UirQYNrNK2KHCLwpqYKWpfQpTfxfdJjhdAOOo
         6ByBbgmqX35RRl+EyRa4Klee53Srbpu8VPg6V0Qgj+d5CRSSdVeQpXKdN+zyTveDE31a
         avYXFfBU/TGi79uO+ltQK0/Hw94iwpkr4o2W5Je2t5b/A6gHhuPkaRoRk3KYDPEurd6T
         YGJQ==
X-Forwarded-Encrypted: i=1; AL+hErFqALIv35zgtYY2YzlhxB+xSLXLgIvfCgqWIQgVN+tn3NBjSea5GUKIS4dm2X3lOcK56nVTE6iwmsxJJg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8TQmuZxatkyTew4J6XgeXjeqNvaZLD+o27Rxt40EhM2zwQWYkP
	AzhCywYFscEqeIB8X4oQosovd34nkjCHTXa7jarz1Z4i4M5PN8Ok44l/
X-Gm-Gg: AZFdTZen3G8+n9gT2w1oBoY938OanVNJelDiTHYVyd701akc1omP6y+3veFse5JdZSe
	+QgaGCR/dW2yvP39jxkDlG81m8AMKK6Hs7nk6rzrWt0jPol5UU1YqFBcKfNXWo1UCjg+IIKPSW/
	bi1IQ1+ZphcZU5jRiy+niTtVruj78EoE17MxvS9X+FmYft1qQEtvPhztgba2e3if3997R6cRiBj
	NIF4FjL92J/aPGWUCqLGFCtl4zj2bqUVRw3ubp89/vFHSmEQ3q9byZMINhAleA+1vAQDG6rjB3B
	TTDsRbcX7cuJh4+Oypcj3QwfaL1yUsojckTNA2zwLEh9WoTC1KhnXKaPisGIq75YDuukuL79xpW
	QQO598oLU3sceOgPU0gafrJ5RXWb5hW+r6eHAT7fOXH+NgX2oRGTmx4F80wfnIjVcF3HlOfWkyZ
	cwr7h5cXgUBRwYL7L7/zlh9GjdsjGeS4UAC6hT/eYo/GcSuTy9+YWQIPv/Op1jz11vw5YawJPu3
	N1rrH8aT5ZS2i5PBH4oQ+eI43ee7slkf+dGjmTk21lSEkfEeULJN54wHf64EAZQ280PN9vzLjcI
	9aFQ7qhgPHp/xtNVs8Tso98JQh75dtJiXJ2A4HpQY0cTpTs3PWshgHKXXCl7RgupwDPI8/7J8xY
	oGs8uBWOK/g==
X-Received: by 2002:a17:906:48cd:b0:c51:249f:7331 with SMTP id a640c23a62f3a-c55960ea512mr30167466b.1.1796756830072;
        Tue, 08 Dec 2026 11:07:10 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:08 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH v3 01/16] staging: media: tegra-video: Move driver to media/platform/nvidia
Date: Tue,  8 Dec 2026 21:06:30 +0200
Message-ID: <20261208190645.69219-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208190645.69219-1-clamor95@gmail.com>
References: <20261208190645.69219-1-clamor95@gmail.com>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The Tegra Video Input drivers are mature and developed enough to be moved
from staging into the media subsystem. TODO file removed. Path in
MAINTAINERS updated. No other functional changes are introduced.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 MAINTAINERS                                                  | 2 +-
 drivers/media/platform/nvidia/Kconfig                        | 2 ++
 drivers/media/platform/nvidia/Makefile                       | 1 +
 .../media => media/platform/nvidia}/tegra-video/Kconfig      | 0
 .../media => media/platform/nvidia}/tegra-video/Makefile     | 0
 .../media => media/platform/nvidia}/tegra-video/csi.c        | 0
 .../media => media/platform/nvidia}/tegra-video/csi.h        | 0
 .../media => media/platform/nvidia}/tegra-video/tegra20.c    | 0
 .../media => media/platform/nvidia}/tegra-video/tegra210.c   | 0
 .../media => media/platform/nvidia}/tegra-video/vi.c         | 0
 .../media => media/platform/nvidia}/tegra-video/vi.h         | 0
 .../media => media/platform/nvidia}/tegra-video/video.c      | 0
 .../media => media/platform/nvidia}/tegra-video/video.h      | 0
 .../media => media/platform/nvidia}/tegra-video/vip.c        | 0
 .../media => media/platform/nvidia}/tegra-video/vip.h        | 0
 drivers/staging/media/Kconfig                                | 2 --
 drivers/staging/media/Makefile                               | 1 -
 drivers/staging/media/tegra-video/TODO                       | 5 -----
 18 files changed, 4 insertions(+), 9 deletions(-)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/Kconfig (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/Makefile (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/csi.c (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/csi.h (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/tegra20.c (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/tegra210.c (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vi.c (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vi.h (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/video.c (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/video.h (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vip.c (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vip.h (100%)
 delete mode 100644 drivers/staging/media/tegra-video/TODO

diff --git a/MAINTAINERS b/MAINTAINERS
index 0b3804f6b3a56..1e0b23ccbcd95 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28081,7 +28081,7 @@ F:	Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-host1x.yaml
 F:	Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-vi.yaml
 F:	Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-vip.yaml
 F:	Documentation/devicetree/bindings/display/tegra/nvidia,tegra210-csi.yaml
-F:	drivers/staging/media/tegra-video/
+F:	drivers/media/platform/nvidia/tegra-video/
 
 TEGRA XUSB PADCTL DRIVER
 M:	JC Kuo <jckuo@nvidia.com>
diff --git a/drivers/media/platform/nvidia/Kconfig b/drivers/media/platform/nvidia/Kconfig
index b211b46877f63..53f34308f5aff 100644
--- a/drivers/media/platform/nvidia/Kconfig
+++ b/drivers/media/platform/nvidia/Kconfig
@@ -3,3 +3,5 @@
 comment "NVidia media platform drivers"
 
 source "drivers/media/platform/nvidia/tegra-vde/Kconfig"
+
+source "drivers/media/platform/nvidia/tegra-video/Kconfig"
diff --git a/drivers/media/platform/nvidia/Makefile b/drivers/media/platform/nvidia/Makefile
index 428415ff83de1..97a94b60fee93 100644
--- a/drivers/media/platform/nvidia/Makefile
+++ b/drivers/media/platform/nvidia/Makefile
@@ -1,3 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0
 
 obj-y += tegra-vde/
+obj-y += tegra-video/
diff --git a/drivers/staging/media/tegra-video/Kconfig b/drivers/media/platform/nvidia/tegra-video/Kconfig
similarity index 100%
rename from drivers/staging/media/tegra-video/Kconfig
rename to drivers/media/platform/nvidia/tegra-video/Kconfig
diff --git a/drivers/staging/media/tegra-video/Makefile b/drivers/media/platform/nvidia/tegra-video/Makefile
similarity index 100%
rename from drivers/staging/media/tegra-video/Makefile
rename to drivers/media/platform/nvidia/tegra-video/Makefile
diff --git a/drivers/staging/media/tegra-video/csi.c b/drivers/media/platform/nvidia/tegra-video/csi.c
similarity index 100%
rename from drivers/staging/media/tegra-video/csi.c
rename to drivers/media/platform/nvidia/tegra-video/csi.c
diff --git a/drivers/staging/media/tegra-video/csi.h b/drivers/media/platform/nvidia/tegra-video/csi.h
similarity index 100%
rename from drivers/staging/media/tegra-video/csi.h
rename to drivers/media/platform/nvidia/tegra-video/csi.h
diff --git a/drivers/staging/media/tegra-video/tegra20.c b/drivers/media/platform/nvidia/tegra-video/tegra20.c
similarity index 100%
rename from drivers/staging/media/tegra-video/tegra20.c
rename to drivers/media/platform/nvidia/tegra-video/tegra20.c
diff --git a/drivers/staging/media/tegra-video/tegra210.c b/drivers/media/platform/nvidia/tegra-video/tegra210.c
similarity index 100%
rename from drivers/staging/media/tegra-video/tegra210.c
rename to drivers/media/platform/nvidia/tegra-video/tegra210.c
diff --git a/drivers/staging/media/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
similarity index 100%
rename from drivers/staging/media/tegra-video/vi.c
rename to drivers/media/platform/nvidia/tegra-video/vi.c
diff --git a/drivers/staging/media/tegra-video/vi.h b/drivers/media/platform/nvidia/tegra-video/vi.h
similarity index 100%
rename from drivers/staging/media/tegra-video/vi.h
rename to drivers/media/platform/nvidia/tegra-video/vi.h
diff --git a/drivers/staging/media/tegra-video/video.c b/drivers/media/platform/nvidia/tegra-video/video.c
similarity index 100%
rename from drivers/staging/media/tegra-video/video.c
rename to drivers/media/platform/nvidia/tegra-video/video.c
diff --git a/drivers/staging/media/tegra-video/video.h b/drivers/media/platform/nvidia/tegra-video/video.h
similarity index 100%
rename from drivers/staging/media/tegra-video/video.h
rename to drivers/media/platform/nvidia/tegra-video/video.h
diff --git a/drivers/staging/media/tegra-video/vip.c b/drivers/media/platform/nvidia/tegra-video/vip.c
similarity index 100%
rename from drivers/staging/media/tegra-video/vip.c
rename to drivers/media/platform/nvidia/tegra-video/vip.c
diff --git a/drivers/staging/media/tegra-video/vip.h b/drivers/media/platform/nvidia/tegra-video/vip.h
similarity index 100%
rename from drivers/staging/media/tegra-video/vip.h
rename to drivers/media/platform/nvidia/tegra-video/vip.h
diff --git a/drivers/staging/media/Kconfig b/drivers/staging/media/Kconfig
index 644aefdb9d41e..8a5f6dcc49adf 100644
--- a/drivers/staging/media/Kconfig
+++ b/drivers/staging/media/Kconfig
@@ -34,8 +34,6 @@ source "drivers/staging/media/meson/vdec/Kconfig"
 
 source "drivers/staging/media/sunxi/Kconfig"
 
-source "drivers/staging/media/tegra-video/Kconfig"
-
 menuconfig STAGING_MEDIA_DEPRECATED
 	bool "Media staging drivers (DEPRECATED)"
 	default n
diff --git a/drivers/staging/media/Makefile b/drivers/staging/media/Makefile
index 584720e91327c..b8d874766371e 100644
--- a/drivers/staging/media/Makefile
+++ b/drivers/staging/media/Makefile
@@ -3,7 +3,6 @@ obj-$(CONFIG_INTEL_ATOMISP)     += atomisp/
 obj-$(CONFIG_VIDEO_IMX_MEDIA)	+= imx/
 obj-$(CONFIG_VIDEO_MESON_VDEC)	+= meson/vdec/
 obj-$(CONFIG_VIDEO_SUNXI)	+= sunxi/
-obj-$(CONFIG_VIDEO_TEGRA)	+= tegra-video/
 obj-$(CONFIG_VIDEO_IPU3_IMGU)	+= ipu3/
 obj-$(CONFIG_VIDEO_INTEL_IPU7)	+= ipu7/
 obj-$(CONFIG_DVB_AV7110)	+= av7110/
diff --git a/drivers/staging/media/tegra-video/TODO b/drivers/staging/media/tegra-video/TODO
deleted file mode 100644
index c821081668942..0000000000000
--- a/drivers/staging/media/tegra-video/TODO
+++ /dev/null
@@ -1,5 +0,0 @@
-TODO list
-* Add support for Ganged mode.
-* Add RAW10 packed video format support to Tegra210 video formats.
-* Add support for suspend and resume.
-* Make sure v4l2-compliance tests pass with all of the above implementations.
-- 
2.53.0

