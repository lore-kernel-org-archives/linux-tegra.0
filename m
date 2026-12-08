Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733718;
	b=GyPs7ZveZ+IHm/DL+lpcsF7T0N1vN+qZqlBGKPFDlSm8JglrEckSfItyxcX+nBpN0WhU
	 sdQdS3WCB3b/MvwEtCfQmOYsYHIKkkHKgilKJbyfTYol3zD4yRf16ftnBDqGh1jrN1LYk
	 +xFdoSafxL2BN/ZVjEK+nq3+cEeQVVEz630kEaOWElSuqwDUVTRYOhLZB71TWUQHPR3Co
	 9IGmzDFa49z1a5iNv/lR3Rft4XxbbtxwsTlRPRB/JTUjhiHxWh0N/Ijb/CAgxA1DbUE7/
	 zVbe8ht7ZbIbYToMebLd0fKwPdmWIjRzCPdajug8TBniMxQKEa3WTTyn2ldwyRBoDdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LYuOJTtauctG5i82XYjL605dOVEGNfGoEWLQO13pvmM=;
	b=xGBy4qupQQ1i2xgbKxljAopsXm6hlLgLASiaNHnLrfrZtmqzYYIeiCqYeLcyggRe63Xr
	 GMqqyenBGHvZkIjVbmKzVrwg9bGS8ds6UDtvsOPkZBIzleMVlfV1LeK+FkbDwEs13pYF9
	 BVEPuyl9jSa2eJnmo7BqrghgcTnpuELk/EtTRb7Fx/+RP730UOWYDB3tqsYqJ46x0Km6E
	 2JYY3XAemNgadj8GJPh35qHUhLEwplRL6GvdJKmClufaR3dKsv6mbjB05xwO3xEPLvIdA
	 PcjTVxxXHcl8+iTGnssyCA+Q9VdAcwSA5e3HbWT24P3eP7x9wkrPovSYDyIHD1Udnow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WLAYhtuQ;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD4F606A684
	for <linux-tegra@vger.kernel.org>; Tue,  8 Dec 2026 12:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD4F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WLAYhtuQ
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55429585ecso131584266b.3
        for <linux-tegra@vger.kernel.org>; Tue, 08 Dec 2026 04:41:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796733716; x=1797338516; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LYuOJTtauctG5i82XYjL605dOVEGNfGoEWLQO13pvmM=;
        b=WLAYhtuQRZJ6q/I8f3zZWzqiAWS+cAQld7fbdo+oiHPjKTeJC9CxwMUnTiVUlYN2OB
         2B1W5FaWszfZjpgyWu62Z2aRC98+tJTKNN/gSMFmdN45sdZqW1U+JHdsnzjfwo3f7Pjw
         ciPJd1kKlwtApb5HTp0ambqc2l3TKp6UY45YA72h+oBTn3xaYOFwotO+7pEkjobYVpO1
         aZOZyDR1AJ5pYyMwn1fR56Xg51uYmCmelqi85UYV10qieexFMwL9GwjI3tX7TozBXOuV
         Mb7Wc5/EVC5gA17audnsSqvcoH9PI1nFUAv925d7H9Br1h8Oi87yWJIZXwdpu2XjWibh
         ObuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733716; x=1797338516;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LYuOJTtauctG5i82XYjL605dOVEGNfGoEWLQO13pvmM=;
        b=f8fF4axpaSmsJLLQXdireMFtYgloyPKmCMfjZUPQlcWYZI0lf2IB/GYenHODnS4sKe
         XT8lg//x6x3S6EfkLdUspP3m841ZBtnNJkZArwOPpJpUwpfIdO3SVwDvpqDMWJNdgDGr
         ifVAoxFr6p1lGQgJBTqRnlSIrgLAY/CSBG0XcVevvAx9KVrjfjCyYptOpmWIthWZOHxE
         g9c4PuvbP8vN2eJBcB7QKS4In8gYCh9zZR7fUMHLR2m7qPMeDNIy9EAR2ViA9yy/dog6
         d0wb9DxUuVzcE2m5JiZ8ldjWYaqNEvG4TS7ddAHyerrZe0PoYWFBO3l+x0e0/Jza4y7w
         N9UA==
X-Forwarded-Encrypted: i=1; AL+hErGEKbDogN/MAHYjN2ubKvjAATneNpFVhByoumZ9GDGNAjqy6vYwJeOis371P3AIYlZAa2krM+jdK6dL5w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9oGL1w29qw85xjx3FgF5kXMb77lYRq/ATY7yS6kFzQlxuXKAUG
	F21Rxg+F7eKKkuWe4yG1bHUWFZjRdWF0eD8+CR7TLwSeBE5IeEAnARld
X-Gm-Gg: AZFdTZfGk51CUcYFLAUPvDjFsEfem2vBfYjdIwtRC+lLxb9AW5CAeW5zr/7FR1Qm9+K
	VJlFv5hWISvFkibRudPd5lz2lF2zR0Q+XK5dfboDO1apkfeYgili6tHVAYW1fFfseybSQ32uXVo
	Hmm+hCZxWXf1MStL88O0B/fisTLBo8gojFZIVZAwoH6fC83OZbjqNJdVmm2C4TecfkgWUgkIUC1
	Xt7fohCHdqFz699T86apqGZrCwzwEpbmUmaWUC9fK9Xpk67caU8vrTbNs91xIPrBxRorcXnonOy
	uS8MDJcUQ0Gxsj7LKraHyVNz53DU4cPQKbLsGKtwlzxu2iwZIUxKn98xqCMSz8a8LnczwTpDzFf
	WzPFfbkgCFu3shdjL/WVBK/yRwh3lP4EWvygt5QG5IOiFX4RIMYmwxbxDlo9PcYHBxO5BzU/3Qz
	7bW1iAMZ36VHzf9h+MpUtivp3AURFzImvit0Ti/gGXaXrargB6xpcooV49OZJXI5gFzPOqktl66
	AWcYZ5CgxTom3RTut5CD8/Otp3VDKG7Hq6z+0a2Jfq6hRqQnDlmuAVeE2TiZ4KqTN4ngPEPnhZR
	w/sY3dA/iihrxdedHhIAaIlvGkr98DSZMR+HkEZBcdllTf8GqOpDGnazHxLZCS0Efkjd9kSKw5P
	qO8DixklqCQ==
X-Received: by 2002:a17:907:3d0d:b0:c55:8f9e:ad15 with SMTP id a640c23a62f3a-c558f9eae5cmr24877566b.43.1796733716235;
        Tue, 08 Dec 2026 04:41:56 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7624sm513146866b.5.2026.12.08.04.41.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:41:55 -0800 (PST)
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
Subject: [PATCH v10 05/12] drm/panel: panel-lg-lh400wv3: Convert to mipi_dbi_write_seq_multi()
Date: Tue,  8 Dec 2026 14:41:34 +0200
Message-ID: <20261208124141.181932-6-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208124141.181932-1-clamor95@gmail.com>
References: <20261208124141.181932-1-clamor95@gmail.com>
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

