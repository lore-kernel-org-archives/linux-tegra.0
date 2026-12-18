Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611145;
	b=kFwYToPelBzx+nIqWivslEp5s/PFzAb8TByNTwS7B6AEPrb4KgU6sNWvJNx5mTvLMx1C
	 2kvfQzb/5Pb/2MPq76Xt0RjBKaog5esFr2q5uXwQcVa86ANIKP42DkgV+mwg9jB2MCA2A
	 SwhGqPrUYIOc9cR4SDEJG6EGBYhcasgwlgNnWDWRJE92cX+G1ucjKtJdgFLyirj6TQdWQ
	 u4nKazwiFHKfVGgaS5UYHUAJCEcqMtaxhkpdkwFS0KKBVH0BhwTYQax9d2/GOJ8hfEsCE
	 0jKqy9y7qOy94rV8x0NOsYVVjDKVZv2RueHQGgM9Glmdl8Yif3ueEmLmB+PQwDOe6HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YXLtC/oejyCZdMmMzGXmVJbbT00sgINHVoVH3pP+Psw=;
	b=P97WCwEzvXmd3WHi//rVBLv49GfJqbn676NFBRQpd3sQsVAZqvXdFnEGaX9OUY4yKwMV
	 saEnXeVIqGR2pfGEy6J7uhC1YTvrlXSThqupmQUjlux8X3IsjyW0hNAmmsz4MaJ+NzmTk
	 MpUXCZdJBOY0Mx/g/iqnfFJE1pwcw9lZDS0Deh50rqxoERimaBDFo/cAnTvoPbLlLU57P
	 0i6WGsL/oKN3sNr9X+N8c7XRzffvi5qWNR+ba+7idsfcxLdgQFqKol4pEXf6DOnXC7VJC
	 zUSPQYbAkst9JTZjvNxZDHwVJ9zZhBuOldeLhs8mtHXp3diaEbITQGTcGOBs2pQhuuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wZPeDsPU;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89909606A337
	for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 16:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89909606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wZPeDsPU
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so18341481fa.0
        for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 08:25:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611143; x=1798215943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YXLtC/oejyCZdMmMzGXmVJbbT00sgINHVoVH3pP+Psw=;
        b=wZPeDsPUzI6L4PbyfXrS1MZkUcuW7dMGhhpDVIGnL6EsssWj2lACe0ddCMJS8vesyl
         BbnsJkoqc1fKJv68WgYfd0dFkwfx2gKH9KvX01Ra7J7b+UzxkXAozwic1Bswz6ntnRhP
         OJfmydpFaoJFAwjnolytoZ4i1Zp/7m9PkmEo/SnaQqTp+RYkEovMCdwNlMG57yBaYhuc
         RwOkC39+Ctn7Fa7zfux3f4fYm2clmLV/dI6rjZH5gpFUgjpAUiHSFZgaxkyNsXOs+S47
         SS+37D39FqJsB+hWus4UvVGzudUbnhGEKZEMD1nkqWBG3z9RNI5ytnLDvjs/REeiYNez
         zNWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611143; x=1798215943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YXLtC/oejyCZdMmMzGXmVJbbT00sgINHVoVH3pP+Psw=;
        b=bgK7rr7xeHRvvLQm0E31XjI7f3G7j/FQg5FRmY5wBupuT/+JiZOb2B9E1X80p3cT/M
         IFab1tj1azYqHdr1pyqJ720HQAEZBwSWo9GJujzR9NBgIAkQvDjlDquYfjTr3fYhJ5lX
         +imR0B9O0v/SB1qzUz0EnluH8rpMPVFR8Bk3afkoSerMx3AvecaVJte7VhEEC00/IByB
         QMV+0jgIwj/xkF5OLXRXBn7miM4qDyRBTWV3dmaW7gYTVLUVlYPOZjmsWJiEMj6tYTFg
         G8mI0b2niT6TVeZDUocELGx2qz2Mz1+8H5fnHdNC642b1f9pU1BUvW8iZOGb+xOl5CXS
         NL+Q==
X-Forwarded-Encrypted: i=1; AL+hErGK8ZeYXjlZG/njQ/iAEvzh0OOKGtlJx3/EVUXg9hF8LUlkrtbqD8qxPaYnW1MxFtw6WCK2ic4PWAJF7Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFwPBaOtdspjyFNlgml/Xu98FGi5bcIxsD+pL/q8xdKbuQeOIyI
	1ytpukuixO0NB06zRIKKfZM9s7aIhpK/gxjZH2uFS1Edwp/lBMUJIsg1
X-Gm-Gg: AZFdTZdOKOG+JD4v5J1ngmoyXwqmDp3tNM8c5YeMQNJ8sM4K5EG+VwOulWPDtF0MG3R
	OLzNPMB+fBDE4RV6XheHJ4KZewhA3Wy//n6J9xSZTu+O5iEPp/AD18/wkFjHo0jvZJytPpnXnpa
	oPA3k42CyBqP/hSjL/Tngg6Zt3BHRfX4ZWWpuujmqyBAwmNI/92iYF99BnLxS5f7MPXQHZvhC0p
	lgoAAc3GaLOF+6D30cMPdR9bHIkmPzohhYAQfS/5ZDX369mpbQfjvFJcNcBSRpRKb0VrzJNZLPv
	biPZLeFqoy39ncZMK9s+Qc7NAtMFizyq1xFibRxXNDjThq9+VX93RyJ8iBAqgQ63cZucteAJXIR
	FQ5BG6t9IXY7bscyHH6v3KfB2VqxZefcyx4JTvFzrAYkbz4gKtrt6OrWO76+wrdkhKkmD/4HIBF
	Izth3GNY7FwcNWENXkpA6epCEYuk59rzOgMxEy2Dz5S5pRrWZgJNAqKfSoCSwhrJ88qN+Wa7jUi
	+bvumeMKF4pmUkgFZQ48ZxOWRc2VOwXxMxwzU30ILLBg/SENSXDdkcEj/cewB8n3pHS0Jdk7QL9
	ANlU2c7Vft5k6WvxBtf0vBE2Gxb0kZKZGE07Ynmn7Xi/s+rqrx2xO4RmMH0kVRpbFgh9nOeiJhw
	MU2aOIzXnj79LSaEZNSAZwCF6wZjPtQo=
X-Received: by 2002:a2e:a802:0:b0:3b0:2508:20bc with SMTP id 38308e7fff4ca-3bba5cf3dfemr13281391fa.15.1797611142500;
        Fri, 18 Dec 2026 08:25:42 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.25.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:25:40 -0800 (PST)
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
Subject: [PATCH v12 04/13] drm/panel: panel-lg-lh400wv3: Convert to use MIPI DBI bus
Date: Fri, 18 Dec 2026 18:24:58 +0200
Message-ID: <20261218162507.144870-5-clamor95@gmail.com>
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

Switch from a generic platform driver to a dedicated MIPI DBI Type B
driver.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/panel/Kconfig             |  2 +-
 drivers/gpu/drm/panel/panel-lg-lh400wv3.c | 34 ++++++++++-------------
 2 files changed, 16 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/panel/Kconfig b/drivers/gpu/drm/panel/Kconfig
index a156341c86817..d040b0985df9d 100644
--- a/drivers/gpu/drm/panel/Kconfig
+++ b/drivers/gpu/drm/panel/Kconfig
@@ -588,8 +588,8 @@ config DRM_PANEL_LG_LG4573
 config DRM_PANEL_LG_LH400WV3
 	tristate "LG LH400WV3 MIPI DBI Type B panel"
 	depends on OF
+	depends on DRM_MIPI_DBI_BUS
 	depends on BACKLIGHT_CLASS_DEVICE
-	select DRM_MIPI_DBI
 	select VIDEOMODE_HELPERS
 	help
 	  Say Y here if you want to enable support for the LG LH400WV3 MIPI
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

