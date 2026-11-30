Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038944;
	b=PBQK3jpOKX4Egzi1LYDcie7g9pDHpPZSKpqYstug8GZoC15y7u1h7BOJ8qb6pbYjBWDl
	 uxFryGeia1Ymz/jZ9VokaEIrA/ZWZT/4mBxiTJ3p8hw87HUqVqWlyOy64tj9ggPLxOvo8
	 Ijtgb0tvtgUSd/I/S5FUKkMXGMBL1MOKwJUNWnSzb2GMapPYYPi0izOXWy6Nd1BRWvIZr
	 aHCYJ7khtXS1SHXbUB4cMveqIYvunkCmfo7kNSdd8Ty/l6vME/w4LA9+2SX2LMmE3oCv3
	 BECw/z8I4fD8iZIvG/uG5TtCJGeXvJDT6p02i/o5xXhDu+teIUHx/6mOi6Mz3S3Zvkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zk35XQqLuKwwcsgeCMoX+XXihrQcIaE5/Eyz4bwd/bQ=;
	b=oYT7RBpuIufIvOkthIF+v0OKBqdb5z2HU0Liz68txoQBkY70HCk0GgKBuuauSW35haDq
	 U55cZqdU/S0otIKU+2eZfllGlq7sDUQJLi+B2v/WolLp2nahSMKjCmL2O0ntm8ZFL5dkC
	 ID9CCA4pxgG9Ln3SUTDnP94faK39YQgoUSm8Sp/1m8RsInIVm4alyXKwe9cQTzqjq7skS
	 GhePXdAhTaJS4OEalH9svXd8QtIrTEYC7jRskea/bKg4nc/5HcwlNFLph68FpSuGn9Ju0
	 SZUyurpOAQcgZ/enFgXp8a20bubtiSZs5buFCznbkF3PIpBIasQIysLUrY86VPT+g+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1niP9wu;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7E5606A681
	for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 11:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A7E5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1niP9wu
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c51d158acc6so467519866b.0
        for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 03:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038943; x=1796643743; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zk35XQqLuKwwcsgeCMoX+XXihrQcIaE5/Eyz4bwd/bQ=;
        b=k1niP9wuZfV0XCOy8YxNsadl/5hcYhu3FTdLUKUSk9wl5TE0opWExFEhZvg6zw7uWE
         FKXc3LQR9dqULNvzIWFfcurWNlCy8s1arcfvTfGem/Z2ag+yYRkPYiQMdxn8TfAYI+KU
         499qoPIhqInSu3F+ZReW488JiU0jo7WtVaR4aQcZqmagLnIf4iE7x4kOO3Ms/5czbISm
         QI5Uto6ArWfkIQ0rH3Kl7BqXxBJacAmXn2n0IVLhiNo3P1pusPOaPRjKTwba2wYNwJCp
         XIsxviCOxmimHAGhD0FYelSZpSg4bJwQ9WPsLIsi+0C0iFqdQ/flCE/1KGCAV6VASYEX
         90Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038943; x=1796643743;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zk35XQqLuKwwcsgeCMoX+XXihrQcIaE5/Eyz4bwd/bQ=;
        b=tkhgCeVkN/Ao6+ZrXzIZdOEXwZJyBC/sJdUg1HQqwdssSWpAG3OKRNuDgG71pPigGT
         +945HLgbyt3bgt8ZO6KD9yoUg9vWtXm7AZYmFw4AYYHThklKssnu5fIbj+kQsI48QOoX
         h36fFsEunvMYcWK/JKDRctrZtUGMeVLmWcsVOr/K5k3Ve4HdsAys/sbWgGfOVG5iHqCs
         LK3TRxPXdVfwjvycYV6niZbOROrmo2hsWfRNTwDN1043hCKW/OMd0ONx88FOG3WwLpwq
         jCzyy0Q4SuOZfNNFCaXe0ykWkLk8126NAcn6+hVBMVSsOvJX7Nb0BEzwSaqC0r1Z4IEq
         QOuA==
X-Forwarded-Encrypted: i=1; AL+hErFpQ+fd6p6yCQnH8E7lsNkFRuXGgnzyitAUNj7Yx3wsyia3X+7vAjf/u59A8aNQRVREpkcopvc4Yz7aOQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/IE64sN3XD+116sE2sp1xWGrGlhP/9Y+CrA4NWyHJQpPLPMzHp
	sSsd3TahFTP1QizPYgDrmr7FQAecF34uaXOeZgIMvggNlmAcZp6p8ggf
X-Gm-Gg: AZFdTZfoivN9woELUOuicaYn91BzyFzaeEfl/DEuZX+eM4K6ET9R2izDKIcKD8Eb7bG
	22gvbsxbNWJSH68b871hsZOr515KF+9MA0ZC2LgzrqYaUmk37k0wUB6aY2LBD9HJJTNa7JUkqzB
	LXHaCURnpLFdWjnFJqrNZa1ntRIaVX6TUGK6KK7mF+j1EKGVTWdGIfI8F8qJilk5tXQhbbsOSVv
	7lHcgia9+2rBmEWjnGR6KCcd0LBVymHca0FEOaL5Xl3omLZvwXRBk4rDIO5GOLVfx+DKA1a3UpM
	QZvZFU8lcx1j+70MndRBv4GwgVW8u1xjsEpKHBJIp8WYox6fWnhXMSxdRzPzAuRIpSxL5KbQvLQ
	Q1NLxQP+/SfjcLyPuQgr1r7dZ+YUNLwrDj7olKXP5/kFLSx+mT79iHvTqmaEAyVgXPHjyuyWCOG
	E3KFWhBhvEozFlktJq+swhYsnBGlRkF8PI41xzV7lElyd6ViQqPY4EVBcXnopCuNlRe8thJaW5d
	GADdesSAu3CvMyfUUm1DFDtEZI1q4EGeLHXkIqsFeW4QGSWztiCroswFANivqZ/TcgGXj6e1ZN0
	1b9RO7E2vJg6U+oA/yxtLU5BbscxVArELbPVOPj2QTTMQ0hX6/Oaabuu/kd0iLhiCOXLm5s54Vw
	LnXX65hkD9A==
X-Received: by 2002:a17:907:7403:b0:c51:36d6:d96d with SMTP id a640c23a62f3a-c513a39efcemr1967582166b.4.1796038942724;
        Mon, 30 Nov 2026 03:42:22 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:42:22 -0800 (PST)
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
Subject: [PATCH v9 04/13] drm/panel: panel-lg-lh400wv3: Convert to use MIPI DBI bus
Date: Mon, 30 Nov 2026 13:41:45 +0200
Message-ID: <20261130114155.72920-5-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130114155.72920-1-clamor95@gmail.com>
References: <20261130114155.72920-1-clamor95@gmail.com>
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

Switch from a generic platform driver to a dedicated MIPI DBI Type B
driver.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/panel/panel-lg-lh400wv3.c | 34 ++++++++++-------------
 1 file changed, 15 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
index 557bcb6f2ca70..6fe9654a7c3e8 100644
--- a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
+++ b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
@@ -6,16 +6,14 @@
 #include <linux/gpio/consumer.h>
 #include <linux/media-bus-format.h>
 #include <linux/module.h>
-#include <linux/of_platform.h>
-#include <linux/platform_device.h>
-#include <linux/property.h>
+#include <linux/of.h>
 #include <linux/regulator/consumer.h>
 
 #include <video/mipi_display.h>
 
 #include <drm/drm_mipi_dbi.h>
+#include <drm/drm_mipi_dbi_bus.h>
 #include <drm/drm_modes.h>
-#include <drm/drm_of.h>
 #include <drm/drm_panel.h>
 #include <drm/drm_probe_helper.h>
 
@@ -25,7 +23,7 @@ static const struct regulator_bulk_data lg_lh400wv3_supplies[] = {
 
 struct lg_lh400wv3 {
 	struct drm_panel panel;
-	struct mipi_dbi *dbi;
+	struct mipi_dbi_device *dbidev;
 
 	struct regulator_bulk_data *supplies;
 	struct gpio_desc *reset_gpio;
@@ -40,9 +38,10 @@ static inline struct lg_lh400wv3 *to_lg_lh400wv3(struct drm_panel *panel)
 ({ \
 	const u8 d[] = { seq }; \
 	struct drm_panel *panel = &(priv)->panel; \
+	struct mipi_dbi_device *dbidev = (priv)->dbidev; \
 	struct device *dev = panel->dev; \
 	int ret; \
-	ret = mipi_dbi_command_stackbuf((priv)->dbi, cmd, d, ARRAY_SIZE(d)); \
+	ret = mipi_dbi_command_stackbuf((dbidev)->dbi, cmd, d, ARRAY_SIZE(d)); \
 	if (ret) \
 		dev_err_ratelimited(dev, "error %d when sending command %#02x\n", ret, cmd); \
 	ret; \
@@ -54,10 +53,6 @@ static int lg_lh400wv3_prepare(struct drm_panel *panel)
 	struct device *dev = panel->dev;
 	int ret;
 
-	priv->dbi = dev_get_drvdata(dev->parent);
-	if (!priv->dbi)
-		return -ENODEV;
-
 	gpiod_set_value_cansleep(priv->reset_gpio, 1);
 
 	ret = regulator_bulk_enable(ARRAY_SIZE(lg_lh400wv3_supplies), priv->supplies);
@@ -73,7 +68,7 @@ static int lg_lh400wv3_prepare(struct drm_panel *panel)
 	usleep_range(10000, 11000);
 
 	return 0;
-};
+}
 
 static int lg_lh400wv3_enable(struct drm_panel *panel)
 {
@@ -129,7 +124,7 @@ static int lg_lh400wv3_disable(struct drm_panel *panel)
 	usleep_range(10000, 11000);
 
 	return 0;
-};
+}
 
 static int lg_lh400wv3_unprepare(struct drm_panel *panel)
 {
@@ -182,9 +177,9 @@ static const struct drm_panel_funcs lg_lh400wv3_panel_funcs = {
 	.get_modes = lg_lh400wv3_get_modes,
 };
 
-static int lg_lh400wv3_probe(struct platform_device *pdev)
+static int lg_lh400wv3_probe(struct mipi_dbi_device *dbidev)
 {
-	struct device *dev = &pdev->dev;
+	struct device *dev = &dbidev->dev;
 	struct lg_lh400wv3 *priv;
 	int ret;
 
@@ -203,6 +198,9 @@ static int lg_lh400wv3_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(priv->reset_gpio),
 				     "Failed to get reset gpio\n");
 
+	priv->dbidev = dbidev;
+	mipi_dbi_set_drvdata(dbidev, priv);
+
 	ret = drm_panel_of_backlight(&priv->panel);
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to get backlight\n");
@@ -211,9 +209,7 @@ static int lg_lh400wv3_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to add panel\n");
 
-	platform_set_drvdata(pdev, priv);
-
-	return 0;
+	return devm_mipi_dbi_attach(dev, dbidev);
 }
 
 static const struct of_device_id lg_lh400wv3_of_match[] = {
@@ -222,14 +218,14 @@ static const struct of_device_id lg_lh400wv3_of_match[] = {
 };
 MODULE_DEVICE_TABLE(of, lg_lh400wv3_of_match);
 
-static struct platform_driver lg_lh400wv3_driver = {
+static struct mipi_dbi_driver lg_lh400wv3_driver = {
 	.driver = {
 		.name = "panel-lg-lh400wv3",
 		.of_match_table = lg_lh400wv3_of_match,
 	},
 	.probe = lg_lh400wv3_probe,
 };
-module_platform_driver(lg_lh400wv3_driver);
+module_mipi_dbi_driver(lg_lh400wv3_driver);
 
 MODULE_AUTHOR("Svyatoslav Ryhel <clamor95@gmail.com>");
 MODULE_DESCRIPTION("LG LH400WV3-SD04 MIPI DBI Type B panel driver");
-- 
2.53.0

