Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611139;
	b=BLC8ys4A/XyQlexfBCGjZuq0NaumS46ayntw15uqG7Tm81Df8UC1iFyCF4gNFqNmAeK7
	 MIBDAOezsl2w6XHiFF8SEU6yAUhweiTenWUGNwqAgAugFK3xjdspdoWUu57wmB6j8wYBZ
	 W4Eczj8lZwNINN/WWQacd6syGdnK5B50nbCzIZHp7ATKKuwRwmC0gq3nm0YX5Vf+IGOy9
	 e9vK6C2D+nYUf4yJ/TiH0xYWQ4TpGwuUATHJi5d63Xb1o0VuFeBDXhD9tL2v9xEffTplS
	 jHunwx+k2NrNF01Ss3gxMzseuOO81AbtTVPiBh3LFradEnLW6CPOKD4Ve+OuCYZEOrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iFPWCEw8WqQwB9OxLQe1m6NFsug4OOimzx26qekXuS8=;
	b=tY2ipVrPGfpVORtlX9vqhGKSj3iolixUvXQh+hW6hJ8BX+lzGraVERalSov7raKcE5Vl
	 VEMiJkCakWV2OXaycZYbTQJV4+QFjDNeuOvfAn+6+kLH68ujCNisPjr4oA6l9zW6ats79
	 3LevsR5jSdo2x1iVe2hCksthmlGssCxyUrePnwWTyQSy8OpLYuGEW3S8Pm6iIQfnZ5Av8
	 RMN+cDrszRbkwvuLZFzDDVSTv3KhlgF84yVxAHvj9XkyCzBmVTXZWC3wAnvI+H9fiNtiC
	 giZiJtBfsSZhgS9mPMaMBL/TH4f/JVI0Xsqk6K0ZAGApS8eZ9y9tFnzBDFAo6cK9EKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBLQ7GcL;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CB4606A689
	for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 16:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2CB4606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBLQ7GcL
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c568849c81so1020494e87.0
        for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 08:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611137; x=1798215937; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iFPWCEw8WqQwB9OxLQe1m6NFsug4OOimzx26qekXuS8=;
        b=XBLQ7GcL8AJh71PlqjiwxWbh8KMBauwIRC/563tbd2Rf/ET3kAFbyVJ+2nNix4R9t2
         1ZkL+lajpnU7zp60ubDBA7tzMnq2BJ3oTk6Bk9IpaYapqE62Y5MjQ0xsGfcSeH+0af3U
         CKTqzgutwwAKxrOJe5pecqLGMd4tanlfeLcLo40SEnvY0RcSdq/ZveCFM6rr8aS6fRNd
         t30xnue9eOJMAazbzlVUQ0x04wzWeA5FzM+jKymvruEEXlGar4YDKo8AEcWM9xIxqkCh
         h+FejKAB4Akw9e3c6lr2M3wm3yTn+V71gkOX2Wndo8f/6vTapew/lJEnVbOI73sB/gEW
         HIGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611137; x=1798215937;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iFPWCEw8WqQwB9OxLQe1m6NFsug4OOimzx26qekXuS8=;
        b=igo2oFf19ia5AvT3o+f4zull+oAPUXDUA4/x66+0vijNtCBwp2SwRoEIIlRPX5dVOR
         TdkofpiAMJY3Jf7cPTZ7PRaniswQICsOZnkqxZDIRdALtBfg8gNOjY5n7jYhD61zwx9U
         NZAvT215uoxRk3o8Ob6NAyRLA4nWJnKYS4+RpSkGUkMXYNgFY+XEmMhn9iHvq5V2sJXv
         xc86hq0PzAgDO4YNbyYukzNe4lmEggdPNWqgO7CHzme3own9DK9TkvMngLNxl0AMkuZV
         Ma0RlLUGtwmI2FW676gfTQilZ2FtHh5i0KS23ED7r7BEck/3ocw/AdRHC8+VMtNB0u8+
         QhRw==
X-Forwarded-Encrypted: i=1; AL+hErFBd41agCuWbPP43HSACQ7/MH4iGi6EMBWJrzckgJpMeia2qjzLVjMS4B+8KNZdYBf9e6FdyxTzTbpLWA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGFYHDN+QdBidL1GdEltAmY2SdozLgHiNVbvShooG0WVq0ozT1r
	aPeRWlY9o4iZl37jrNBVT7dZOTybKEp78sYz30qeHgQIGOUB8AZnk/Fz
X-Gm-Gg: AZFdTZeTAlebshP5BFz05w2zYRATuSveNdyAYrOYuL+J2e/KHmXLobWcxL6ulm+K0xg
	bQJZpBbh3JZCox+aaRthmrzF0YQQnij0OOWDOc4AdmEbeLjcEi7R2zED0IK04DWevpKtVNOVF4t
	qrgZf6uT59gxnavPf7b9AkdKhfZUYm7lkKPCskq3e3HmrCJt/2gjNpbS1H5yZ8CVo4YDEviZJZZ
	zE/TbSjawI5XkK/sAyUu/bRe9ge7yetbgeSaPv/NFBadgkRx4qB7zl2YDnXZD6xycvSs8fP0k3r
	m/0gmihLn1BTzYqHsizFfm7yMMowICT1ZOvdFKdETsXGyzZeKCBEWJUu7/N/mpWMxgnwe6KQzJB
	7Y3AwWGa+VzezAlMQOFZxfGQgSdLbDBEOp/GV/mUZYFx488dNJWTJFXGlTlS2VQJ2T2HqORX12N
	V17gTingyVSZNb7YD4zLEE0d7ddgbay82vJ+yBPTSExpcUyE4uTuUIlQvFuaU1pSD8wBzIgCbZn
	hVmLheBqPCWsCMna44w1C1SVyx4FelJbeCfeq4KLmZRWW0qgEuiIG9hhChwN01vyOwccbVm7RxB
	fw5m5H5khQePoG5+wFIZIH5wzP4IhtjxpAmkvPqGe79qJlFM4wwaMJM1vd9o4jFp4HMX/7JBIwU
	CcrkTcC6Ys8dH7y9u4riEPXaX71XJwUA=
X-Received: by 2002:a05:6512:3e20:b0:5c5:6a84:80a with SMTP id 2adb3069b0e04-5c56a840852mr946732e87.27.1797611136947;
        Fri, 18 Dec 2026 08:25:36 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.25.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:25:35 -0800 (PST)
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
Subject: [PATCH v12 02/13] drm/panel: panel-hitachi-tx10d07vm0baa: Convert to use MIPI DBI bus
Date: Fri, 18 Dec 2026 18:24:56 +0200
Message-ID: <20261218162507.144870-3-clamor95@gmail.com>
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
 drivers/gpu/drm/panel/Kconfig                 |  2 +-
 .../drm/panel/panel-hitachi-tx10d07vm0baa.c   | 32 ++++++++-----------
 2 files changed, 15 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/panel/Kconfig b/drivers/gpu/drm/panel/Kconfig
index 40d186d41eae7..a156341c86817 100644
--- a/drivers/gpu/drm/panel/Kconfig
+++ b/drivers/gpu/drm/panel/Kconfig
@@ -292,8 +292,8 @@ config DRM_PANEL_HIMAX_HX8394
 config DRM_PANEL_HITACHI_TX10D07VM0BAA
 	tristate "Hitachi TX10D07VM0BAA MIPI DBI Type B panel"
 	depends on OF
+	depends on DRM_MIPI_DBI_BUS
 	depends on BACKLIGHT_CLASS_DEVICE
-	select DRM_MIPI_DBI
 	select VIDEOMODE_HELPERS
 	help
 	  Say Y here if you want to enable support for the HITACHI
diff --git a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c b/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
index 83c2af1be9755..8c17132728807 100644
--- a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
+++ b/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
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
 
@@ -25,7 +23,7 @@ static const struct regulator_bulk_data hitachi_tx10d07vm0baa_supplies[] = {
 
 struct hitachi_tx10d07vm0baa {
 	struct drm_panel panel;
-	struct mipi_dbi *dbi;
+	struct mipi_dbi_device *dbidev;
 
 	struct regulator_bulk_data *supplies;
 	struct gpio_desc *reset_gpio;
@@ -40,9 +38,10 @@ static inline struct hitachi_tx10d07vm0baa *to_hitachi_tx10d07vm0baa(struct drm_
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
@@ -54,10 +53,6 @@ static int hitachi_tx10d07vm0baa_prepare(struct drm_panel *panel)
 	struct device *dev = panel->dev;
 	int ret;
 
-	priv->dbi = dev_get_drvdata(dev->parent);
-	if (!priv->dbi)
-		return -ENODEV;
-
 	gpiod_set_value_cansleep(priv->reset_gpio, 1);
 
 	ret = regulator_bulk_enable(ARRAY_SIZE(hitachi_tx10d07vm0baa_supplies), priv->supplies);
@@ -73,7 +68,7 @@ static int hitachi_tx10d07vm0baa_prepare(struct drm_panel *panel)
 	usleep_range(10000, 11000);
 
 	return 0;
-};
+}
 
 static int hitachi_tx10d07vm0baa_enable(struct drm_panel *panel)
 {
@@ -243,9 +238,9 @@ static const struct drm_panel_funcs hitachi_tx10d07vm0baa_panel_funcs = {
 	.get_modes = hitachi_tx10d07vm0baa_get_modes,
 };
 
-static int hitachi_tx10d07vm0baa_probe(struct platform_device *pdev)
+static int hitachi_tx10d07vm0baa_probe(struct mipi_dbi_device *dbidev)
 {
-	struct device *dev = &pdev->dev;
+	struct device *dev = &dbidev->dev;
 	struct hitachi_tx10d07vm0baa *priv;
 	int ret;
 
@@ -264,6 +259,9 @@ static int hitachi_tx10d07vm0baa_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(priv->reset_gpio),
 				     "Failed to get reset gpio\n");
 
+	priv->dbidev = dbidev;
+	mipi_dbi_set_drvdata(dbidev, priv);
+
 	ret = drm_panel_of_backlight(&priv->panel);
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to get backlight\n");
@@ -272,9 +270,7 @@ static int hitachi_tx10d07vm0baa_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to add panel\n");
 
-	platform_set_drvdata(pdev, priv);
-
-	return 0;
+	return devm_mipi_dbi_attach(dev, dbidev);
 }
 
 static const struct of_device_id hitachi_tx10d07vm0baa_of_match[] = {
@@ -283,14 +279,14 @@ static const struct of_device_id hitachi_tx10d07vm0baa_of_match[] = {
 };
 MODULE_DEVICE_TABLE(of, hitachi_tx10d07vm0baa_of_match);
 
-static struct platform_driver hitachi_tx10d07vm0baa_driver = {
+static struct mipi_dbi_driver hitachi_tx10d07vm0baa_driver = {
 	.driver = {
 		.name = "panel-hitachi-tx10d07vm0baa",
 		.of_match_table = hitachi_tx10d07vm0baa_of_match,
 	},
 	.probe = hitachi_tx10d07vm0baa_probe,
 };
-module_platform_driver(hitachi_tx10d07vm0baa_driver);
+module_mipi_dbi_driver(hitachi_tx10d07vm0baa_driver);
 
 MODULE_AUTHOR("Svyatoslav Ryhel <clamor95@gmail.com>");
 MODULE_DESCRIPTION("HITACHI TX10D07VM0BAA MIPI DBI Type B panel driver");
-- 
2.53.0

