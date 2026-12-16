Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436230;
	b=bQKJnyAtVW85mrPsEGQtqZSniaamZj28PVUuzcL4HIsWLFJuD2Ia2awuCpPePVrMBuuK
	 GIu5piiuPUCYnSnPRCkd71AURfkum5zqve2Qb76o+QC7Z3kT1y2LFgZEYgUzRGwYoeh8h
	 MzlKmFn7F1PBaqlYog7WWP5d+qC7T0SxWGOqfoxrg4qUWOK41jLYcJPz6JCDcqxWEpSg7
	 pCemJg+cKp0JNSC9eC/idHCY90NsuHPhDfNrQFXyED6Um4lO1REOQ4qI41LglDlMk7nsJ
	 PAwyFgRpUN8CfTUkag+btDSKVGVflv9NhMsZthPmir39U13MyULZGv1+T1yo4qQ0Hhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LYuOJTtauctG5i82XYjL605dOVEGNfGoEWLQO13pvmM=;
	b=x+p7/WzuMtEB5NMXu2Msn8k+EXIR65cE4LQ74+w30lnc4U3FN0YIf0CvqrPN095t1rcK
	 ttlBjFCG9Lt525UFDGriwSekOTDnPHv7UOw5aVPRKPfr9lyTEzFi8H97M6BtoXxK8LB+V
	 MqvJk9e4PwbE9hD//iwcG9OEaY046FgIDD36QZI8BcJNgWBBYpvmGg95yYgD5lrN+h9TD
	 h1Ho2IPOOYzXLMLQKVSQ/VUwz14ughqMOvaD+PBjtCLpOFVgH22lFvLPZf8HAc0/Fx7hV
	 9ilSYCiYvj0JMx0VkcVi0NONSc2jlLLTBaiWgNGBq+kp4x82x5PJLiR1kp19NIFpOkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jm9cahDa;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C73606A6B4
	for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 15:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33C73606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jm9cahDa
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a2d1c96dso2052540e87.2
        for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 07:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436228; x=1798041028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LYuOJTtauctG5i82XYjL605dOVEGNfGoEWLQO13pvmM=;
        b=jm9cahDaKL9f1M6NTDOuNivhA9gbBIsUKH+/oWtsj+YGfBRN4lQx/uLGOwiRGSPntw
         O86cpneydMF8dQqqoiqNEJ71giIa0JLnp9sft4ICL6Kbh4nZ5VajMq9i5N+Wwiu5YRxA
         OoCUTjtvtCWV3TbnI/oiLqzQjcvyEGnZYtCEEyUGLssa+THUR9fwPHbzNdGsx5ZFpqha
         xeLAnN+N8MR6CzTSWrBpCiWBRCu87reU0VYZXXXRl5irtk36osgfU8igRNc/0Ol9MYUS
         akZTy7SODbMj7k1/jwd23AAMSb3bNU4z05t90VzukECETgq1hhoq6RiliA8aIN0KglF6
         2IGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436228; x=1798041028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LYuOJTtauctG5i82XYjL605dOVEGNfGoEWLQO13pvmM=;
        b=dZhIFI3ZIRMIcJGZ+UC6X1LLFauTiVfo9cwzHBP2I1TRfpWZ5iPwywhRKMCtyZE0j2
         /ywUMW4UYmj6tigQyfhaTR24GAo6Y6COOFpSSE1FPl7chggCjrq6nGSvCWw7gdpjSvy4
         0WbxksoIzRjN2rRZsZ014dp+DKQjgpvEWgbXFrw6pRXEgONqGU60v3f+8S2IovO9O7vl
         RfFf3qU+1/GtpydeKJ2bBydwkJM4I7FCsSjQ5gwhPHePnpmoi9xZwyxOuBv73Ow6pyIp
         Ye+NMLTZw/Kz7BsD4y/UCTFDozwlVLa69W+UAwIlpPhd+QN+Fcy5Y8RdDhbnJAiQMxxH
         hWLw==
X-Forwarded-Encrypted: i=1; AL+hErHJPsubBAmoydGi3ujUAj+DG4aBnUj0VBVX8A4VOs7tLIqoX6tE6WHRYNWnHdg2HPUprOlEsxo2cq06HQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGj9+MBq3XaBrwTsO1D0fFJAO6kYdw8aY9alNEkdIVpZWslvD6z
	3hQfw5ZtGvt6iPjy8mP0YbKeRWFL806+qYnpecIVF2QZoHDV6YCW+ehT
X-Gm-Gg: AZFdTZfDR7Iyr25ZhEOW6qrRgP5sDhWjWTygPctwYXDpGwN1TOTfCPywrDyeoSzSaVh
	CTrCrF/VyoIo2F0Yt3XIdiUImkrG/sWJ40D6KgVLX5QYcyW76QyFk20hhxIj4IeWeKliTbhz2y1
	sAfB8ncvmFXsQFrUfNfanlsKz3moVDkwkIZs2SVOsXMk39Seo3aNK+YlZKVmsa3tWQW6av7JGS4
	b9pCZlKzSj/zvklkWtc9KOin8qDKZepAvOfmwgsTX8ZVMz5uHohhmTsVgsk/gkHD8wcG8Ho7KNM
	K01UfEEtIrGOOZeE6BKKy58vfx5c3NM4AmmAj55WKP1+KQ7owLflLCnqRCM08h0VzENVqZ3Xo11
	6uDEY2RxrlcyAyBwApy6ukFOxRpoup3xmVDSWEQGB/WUn6iMxIaiLSvI5YIHLsfKvBGmli644Zp
	7Q4ePOvmpKsZSWtb6GpnPKN5msYPOnSN3cv7vpkvSkDnaTIdQBhBSS8a68pY7R786D1WRzc0QbF
	7wIX5B23inJJwmvTWEArDFazW38w9DmVTIUOfjhlQB5hHZtsEImiXHaAyur4KvTmCIIV6xlbQsw
	AQlFVV2hRg5U96zD/Vrun5OgfzzLnj1oQHkHUKQ16vr5smsKf8IVH3QfKIhINMCEU7kGsjaBaas
	3FqEAaDbpPuo+BnXNdV1Dq/n40KOsr48=
X-Received: by 2002:a05:6512:10d6:b0:5c3:9ff0:cf73 with SMTP id 2adb3069b0e04-5c54dd1d5d5mr999534e87.20.1797436228293;
        Wed, 16 Dec 2026 07:50:28 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:27 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v11 05/13] drm/panel: panel-lg-lh400wv3: Convert to mipi_dbi_write_seq_multi()
Date: Wed, 16 Dec 2026 17:49:48 +0200
Message-ID: <20261216154956.405944-6-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216154956.405944-1-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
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

Switch from the internal panel command-sending macro to a generic one to
improve code reuse.

Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/panel/panel-lg-lh400wv3.c | 91 ++++++++++-------------
 1 file changed, 40 insertions(+), 51 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
index 6fe9654a7c3e8..f2dad3a6a2b7e 100644
--- a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
+++ b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
@@ -34,19 +34,6 @@ static inline struct lg_lh400wv3 *to_lg_lh400wv3(struct drm_panel *panel)
 	return container_of(panel, struct lg_lh400wv3, panel);
 }
 
-#define panel_dbi_command(priv, cmd, seq...) \
-({ \
-	const u8 d[] = { seq }; \
-	struct drm_panel *panel = &(priv)->panel; \
-	struct mipi_dbi_device *dbidev = (priv)->dbidev; \
-	struct device *dev = panel->dev; \
-	int ret; \
-	ret = mipi_dbi_command_stackbuf((dbidev)->dbi, cmd, d, ARRAY_SIZE(d)); \
-	if (ret) \
-		dev_err_ratelimited(dev, "error %d when sending command %#02x\n", ret, cmd); \
-	ret; \
-})
-
 static int lg_lh400wv3_prepare(struct drm_panel *panel)
 {
 	struct lg_lh400wv3 *priv = to_lg_lh400wv3(panel);
@@ -73,57 +60,59 @@ static int lg_lh400wv3_prepare(struct drm_panel *panel)
 static int lg_lh400wv3_enable(struct drm_panel *panel)
 {
 	struct lg_lh400wv3 *priv = to_lg_lh400wv3(panel);
-
-	panel_dbi_command(priv, MIPI_DCS_EXIT_INVERT_MODE);
-	panel_dbi_command(priv, MIPI_DCS_SET_TEAR_ON);
-
-	panel_dbi_command(priv, MIPI_DCS_SET_PIXEL_FORMAT, MIPI_DCS_PIXEL_FMT_24BIT |
-			  MIPI_DCS_PIXEL_FMT_24BIT << 4);
-
-	panel_dbi_command(priv, 0xb2, 0x00, 0xc8);
-	panel_dbi_command(priv, 0xb3, 0x00);
-	panel_dbi_command(priv, 0xb4, 0x04);
-	panel_dbi_command(priv, 0xb5, 0x42, 0x10, 0x10, 0x00, 0x20);
-	panel_dbi_command(priv, 0xb6, 0x0b, 0x0f, 0x3c, 0x13, 0x13, 0xe8);
-	panel_dbi_command(priv, 0xb7, 0x4c, 0x06, 0x0c, 0x00, 0x00);
-
-	panel_dbi_command(priv, 0xc0, 0x01, 0x11);
-	panel_dbi_command(priv, 0xc3, 0x07, 0x03, 0x04, 0x04, 0x04);
-	panel_dbi_command(priv, 0xc4, 0x12, 0x24, 0x18, 0x18, 0x02, 0x49);
-	panel_dbi_command(priv, 0xc5, 0x65);
-	panel_dbi_command(priv, 0xc6, 0x41, 0x63);
-
-	panel_dbi_command(priv, 0xd0, 0x00, 0x46, 0x74, 0x32, 0x1d, 0x03, 0x51, 0x15, 0x04);
-	panel_dbi_command(priv, 0xd1, 0x00, 0x46, 0x74, 0x32, 0x1d, 0x03, 0x51, 0x15, 0x04);
-	panel_dbi_command(priv, 0xd2, 0x00, 0x46, 0x74, 0x32, 0x1f, 0x03, 0x51, 0x15, 0x04);
-	panel_dbi_command(priv, 0xd3, 0x00, 0x46, 0x74, 0x32, 0x1f, 0x03, 0x51, 0x15, 0x04);
-	panel_dbi_command(priv, 0xd4, 0x01, 0x46, 0x74, 0x25, 0x00, 0x03, 0x51, 0x15, 0x04);
-	panel_dbi_command(priv, 0xd5, 0x01, 0x46, 0x74, 0x25, 0x00, 0x03, 0x51, 0x15, 0x04);
-
-	panel_dbi_command(priv, MIPI_DCS_SET_COLUMN_ADDRESS, 0x00, 0x00, 0x01, 0xdf);
-	panel_dbi_command(priv, MIPI_DCS_SET_PAGE_ADDRESS, 0x00, 0x00, 0x03, 0x1f);
-
-	panel_dbi_command(priv, MIPI_DCS_EXIT_SLEEP_MODE);
+	struct mipi_dbi_multi_context ctx = { .dbidev = priv->dbidev };
+
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_EXIT_INVERT_MODE);
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_SET_TEAR_ON);
+
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_SET_PIXEL_FORMAT, MIPI_DCS_PIXEL_FMT_24BIT |
+				 MIPI_DCS_PIXEL_FMT_24BIT << 4);
+
+	mipi_dbi_write_seq_multi(&ctx, 0xb2, 0x00, 0xc8);
+	mipi_dbi_write_seq_multi(&ctx, 0xb3, 0x00);
+	mipi_dbi_write_seq_multi(&ctx, 0xb4, 0x04);
+	mipi_dbi_write_seq_multi(&ctx, 0xb5, 0x42, 0x10, 0x10, 0x00, 0x20);
+	mipi_dbi_write_seq_multi(&ctx, 0xb6, 0x0b, 0x0f, 0x3c, 0x13, 0x13, 0xe8);
+	mipi_dbi_write_seq_multi(&ctx, 0xb7, 0x4c, 0x06, 0x0c, 0x00, 0x00);
+
+	mipi_dbi_write_seq_multi(&ctx, 0xc0, 0x01, 0x11);
+	mipi_dbi_write_seq_multi(&ctx, 0xc3, 0x07, 0x03, 0x04, 0x04, 0x04);
+	mipi_dbi_write_seq_multi(&ctx, 0xc4, 0x12, 0x24, 0x18, 0x18, 0x02, 0x49);
+	mipi_dbi_write_seq_multi(&ctx, 0xc5, 0x65);
+	mipi_dbi_write_seq_multi(&ctx, 0xc6, 0x41, 0x63);
+
+	mipi_dbi_write_seq_multi(&ctx, 0xd0, 0x00, 0x46, 0x74, 0x32, 0x1d, 0x03, 0x51, 0x15, 0x04);
+	mipi_dbi_write_seq_multi(&ctx, 0xd1, 0x00, 0x46, 0x74, 0x32, 0x1d, 0x03, 0x51, 0x15, 0x04);
+	mipi_dbi_write_seq_multi(&ctx, 0xd2, 0x00, 0x46, 0x74, 0x32, 0x1f, 0x03, 0x51, 0x15, 0x04);
+	mipi_dbi_write_seq_multi(&ctx, 0xd3, 0x00, 0x46, 0x74, 0x32, 0x1f, 0x03, 0x51, 0x15, 0x04);
+	mipi_dbi_write_seq_multi(&ctx, 0xd4, 0x01, 0x46, 0x74, 0x25, 0x00, 0x03, 0x51, 0x15, 0x04);
+	mipi_dbi_write_seq_multi(&ctx, 0xd5, 0x01, 0x46, 0x74, 0x25, 0x00, 0x03, 0x51, 0x15, 0x04);
+
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_SET_COLUMN_ADDRESS, 0x00, 0x00, 0x01, 0xdf);
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_SET_PAGE_ADDRESS, 0x00, 0x00, 0x03, 0x1f);
+
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_EXIT_SLEEP_MODE);
 	msleep(120);
 
-	panel_dbi_command(priv, MIPI_DCS_WRITE_MEMORY_START);
-	panel_dbi_command(priv, MIPI_DCS_SET_DISPLAY_ON);
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_WRITE_MEMORY_START);
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_SET_DISPLAY_ON);
 
-	return 0;
+	return ctx.accum_err;
 }
 
 static int lg_lh400wv3_disable(struct drm_panel *panel)
 {
 	struct lg_lh400wv3 *priv = to_lg_lh400wv3(panel);
+	struct mipi_dbi_multi_context ctx = { .dbidev = priv->dbidev };
 
-	panel_dbi_command(priv, MIPI_DCS_SET_DISPLAY_OFF);
-	panel_dbi_command(priv, MIPI_DCS_ENTER_SLEEP_MODE);
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_SET_DISPLAY_OFF);
+	mipi_dbi_write_seq_multi(&ctx, MIPI_DCS_ENTER_SLEEP_MODE);
 	msleep(150);
 
-	panel_dbi_command(priv, 0xc1, 0x01);
+	mipi_dbi_write_seq_multi(&ctx, 0xc1, 0x01);
 	usleep_range(10000, 11000);
 
-	return 0;
+	return ctx.accum_err;
 }
 
 static int lg_lh400wv3_unprepare(struct drm_panel *panel)
-- 
2.53.0

