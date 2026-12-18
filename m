Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611149;
	b=WluzhdhmDnHD6nISUyYwYYJLQGY6kLwoAhGCe711af6TOJMWhxj8taPi0u0rFFUXqRJp
	 zJ4swOth7xZEVXKB0faG7q3cj69mcmxwHJuWHvivxLz3A7nSB+TI3CCmDlY0ozR6AUkkC
	 EKSrSBzEy7/LPOcnXN8WKFpMCvFEdQN1rsKPqtZEji4IAiTeBwhkYcwoHz2IIL1AQzEYY
	 +VfxB11g2t2vSiG8piQ6XRTcAD/xo33bLnEbPY3BjM2gnwFdbLArgsNh3PBhM/NRNcM7/
	 b/SdjpHhvfYJXWOA6U38R90MjZWigLlRh5UC50fHrroSbWeAxc6qGqKGlLeQKojvicQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZfrhKz2KiqiaKKK7kjo8wT/dP5Qfvh6QApzfAVJ+qqI=;
	b=S1pgVj4nsu1o2XtXbaRWOiUBAy+v+geGkEepcifgHRd2bKyId6aXu3aykYIkhOITgQUr
	 gNjnPYsNRf+XnvTqKIngrA7fYZTybP4sZJuH0JjADsTxu/C7e6P/tQ4cnAgp+DbpWTZe/
	 PR0MeEHirkdud3AexnL8hyY7qB7dRffGe4EaC7lwv6YScO0OHYihtOAeCXljzpCNE9jLx
	 TnNGYSdJ5acJ2HF5+k7bMSJynDYB0yk9nW753Onw8XHRdJ3w3tLXre8y2vCSPwPh3xZ2l
	 Za5Wwb0kKLVDaAACnaH5LgpFCYtepoT0/vv7aEaR56j8CgCak7iqXG/APnKS+Bcv7HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSuCnKDu;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8DF606A68D
	for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 16:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A8DF606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSuCnKDu
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso18712591fa.3
        for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 08:25:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611145; x=1798215945; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZfrhKz2KiqiaKKK7kjo8wT/dP5Qfvh6QApzfAVJ+qqI=;
        b=NSuCnKDuRGWqt64TYrp2SSd+msBri+VwTIk3bd8QDvrokZM1TfVj3BQOB4cWTBly2N
         zT2E5CmWYGyBg9Lg8Bl4yUkLvq0Fw8EzGrQlfJIUBSk8MjDIXv8qHoIIBvKN9FZVSHJR
         3NSJFEyLxUl1ayA270/RxVNoEFzTaWNtYBjXkcaYnkIpBxVaY5jii2uz8J5vvO0Z0ySs
         V0b9asYZfgu0ngHlW0Gzph0AT3Nlt57py+cPJkyCwY4kgPwWPc9w+4GM/Ju3SynPjEI+
         WlAfJj3cGw38VsaG3k1EIIfxUxtNSYKyU47krKBmQ0wU/NJxcnu0kysX1A1htsmqo+Jy
         QqmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611145; x=1798215945;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZfrhKz2KiqiaKKK7kjo8wT/dP5Qfvh6QApzfAVJ+qqI=;
        b=DiIkQlaSTcyqXQ60UlNWCre9DUZddNPz60hj9K6Mte1vnyHRaFSDLMtl4E++DBiYzM
         IIQMR6CCTIq1hPuKAqWsXCnZgw29vGfoH/B+mQP1LI5t2yeXuCkeY5oHv3UVG2OrRiie
         egXY1qk3UTXtClAIhUiLUqnE/DjyHeC/D5Ey9U0GAK/POhJUdLrBqQjSTGcxtOTJkZCZ
         eEJALtk0Ncp1Esgtk7EuUc6NIcpS9p2y2rB/PlYIVv08HSpq55hFHL4+gGkS2fg7gIf8
         gpuzxoQI0xjRzdk12fN8z16TLRka+/pe35JXOcwi5ZiuhYkATEgtYxunmJa4eSXfmk3Z
         t2nA==
X-Forwarded-Encrypted: i=1; AL+hErFsAapJ47s0ZFI8dzZACWeMB/ZhrDLMCzbolDk5K/ESb2cSbf9Heo8tTCxEzhxblFRz2nIEwTe+ZVOdWA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEYN4ASEyLlBMGKbNmaNl6WZHewc8ZHf42ttozyWpmMln9gp5T8
	GtCwcuMHuOlwHPDFT1OtREy2UL4yVc8G6qhvq4QbbXQ0CzWg7IDHKD1j
X-Gm-Gg: AZFdTZftXeMj3pXyJQVu4O09+zoQgHsGqXIoC2jP2Mi4uKUBJ34uwuHR95umLlHYlVp
	FnI6z47Kk1aFSpMNWrLwPEArZeiQOUxQwA4pzguW26k7+WKUpuXF5KvaQsIqkHB2jndY89DlpmP
	QNy7ruXumBqDDpeBu/tsIeNXMCghT/DSPoh5JPoa5oNqO7ixqpNrmAxONGmwwHKc3Dag9xwDhQl
	BnoUrDWWgF52F6QR2PNmSoTpW6SeWn+G3hIa5nx1uoRZNqF0+j1k3lgztWoKYylhm/soZCra/4g
	HxgOpkG1+G7nT492+WXrq6MzOmzuYPuHQx3X6CH/7/n0kSUKflLz3LNTUnyP/XKGVwO/qqHOuWF
	wMg3e8c2iXkagu+wjb2qZGZAzsBgqZmMhzbVnDkuaFdH7sNARxiVC1US1f6oUIbWF2XZFeR6G2R
	1R0eGp84CJ+cpYPxceTDlcxBeJbeG0z7egDXX/AtAO7uWn6tFL9cuj5FscBxbrVQAcqayKmBtxb
	aWDZtK4xvO0+YZOTlYVMBWncN7fxSTO+ScUyTNIqwxKkIqMrKsMjn3Vl0mZMiX2d1zzQfSGy5bj
	F2ZIG4dCUP1O1U70H129T+3HWe5BTmF1lrzZZ+ihDLFxf5+2qClh5lubjp17/PtbGyHEZbWb2ZM
	SXocDHJJmMTaOUA9OcmZIHY75TAZ07CTi
X-Received: by 2002:a2e:9a14:0:b0:3b0:277b:5632 with SMTP id 38308e7fff4ca-3bba55fa2cfmr13120501fa.15.1797611145316;
        Fri, 18 Dec 2026 08:25:45 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:25:43 -0800 (PST)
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
Subject: [PATCH v12 05/13] drm/panel: panel-lg-lh400wv3: Convert to mipi_dbi_write_seq_multi()
Date: Fri, 18 Dec 2026 18:24:59 +0200
Message-ID: <20261218162507.144870-6-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218162507.144870-1-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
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
 drivers/gpu/drm/panel/panel-lg-lh400wv3.c | 89 ++++++++++-------------
 1 file changed, 39 insertions(+), 50 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
index 6fe9654a7c3e8..526ff7b9466a5 100644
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
@@ -73,54 +60,56 @@ static int lg_lh400wv3_prepare(struct drm_panel *panel)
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
 
 	return 0;
-- 
2.53.0

