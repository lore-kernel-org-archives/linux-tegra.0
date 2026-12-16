Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436224;
	b=usvS4gSSiMfIiv42pSbO1A/4bKe5dY+rbaRBecJGFeJrGGuZe2RcQeYGZhD417SOdUds
	 gU7OMQzcGptR1jj2872OYO8HoSLcCPpGd6k1nD0ZVVLuNNOLKNGwJ1PFoD4kD55d8Wjm1
	 HsfmexJJ0bnMKs6RtaihjckyxzmfzZniUcsDkXYUDA9+XdMMUK89L6/na8mGtaluvAo03
	 VeZ5XDuT4k7jxNwN9/58Yb9d/obUuEC0arWZBb2K+E6+5G4NBVIDo7ww6jmlR3v47IkeV
	 G5/YIupVEjtMkAN8Skhj7hiJAVEYds7NDosXVzHyS9xubeRynsFRMfyq20jawb5PAdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gHiiSrkEhnQSpV9IaTv1vtM7tLYXaaBZHf+tMgfOFbY=;
	b=kna9GdDnHUA2QKG1Y9nh/7IEfo5pEOrCysiQnX9frBrmFtPXnjK5a24KzYYDaRNVG8/f
	 TiWa4BC2TWa//3hIfqLl0xpSVKreqe5OGJpfhggpxMm/aGYjEwTGllYl3PNwvMk3VBWTQ
	 6/GMITyDnbWsXGEAOJwcwh18twv/FhzOKJv1fW9A4MaWMcDaMyMGBLWLAbvud7+5DJCE6
	 DOrfiOI7ZUZdGOMY2z6z2iVsteoy3A1cBzaaBVDvYhFl4zB0TSCyK1mbdZ+nYsXlcB2jk
	 fmaYRWtVDqCkAjyL8tfmkeExABBMXIdM5iZpGpEh9wZYtIJk+VO06++JN4Yxd/fJRrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lR8x7UZk;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2AEF606A32C
	for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 15:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2AEF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lR8x7UZk
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a5476ed9so1466391e87.1
        for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 07:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436222; x=1798041022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gHiiSrkEhnQSpV9IaTv1vtM7tLYXaaBZHf+tMgfOFbY=;
        b=lR8x7UZk5WOZln5SrVcneYV5CZ87OEFpM8kHnifG8/MsrBn4aQZVHkGM1o4hssJvoj
         rAW2OlqZGC2D9+b20wFIZKr/xOIb5w5ttzRLivtaR8jGrh0Kt1GQ+Qd9iG/KUGdU0guN
         7MFbbGfh6v4az90FELSEungC1pgjGB8tRVjwVx0Z96c50afXiY0yMLDDJ/LBawy8fNX0
         eeMzSXBz2ItYFfKiKOvWRkQSO0OXjAvM8D63F2KCo+6jDkcd4dSyq3QofnCBPgdAkl2K
         a8Mwiok2M5VBwU2MCNQFEy67uM9uh2U7tyTSiuLW1FY6uqeGra/CafIHgTC/jWcpF6rt
         c6vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436222; x=1798041022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gHiiSrkEhnQSpV9IaTv1vtM7tLYXaaBZHf+tMgfOFbY=;
        b=CrtdOmvrsUc8qQWBdwAVcz+7G49NqyDD598K08ndp3aROLmNXXOxZ6ZrxY2iA/2En3
         4tQ9jMkFD9PTa+BvilcUIUrE0POoay826QiaBGzlTkvtojqvJhYMCIx6RI5YfWCf9peR
         v5yUdGUY56mPkj/u8gHw7pK93JmtnUt3Tag9HViQdMdWQ8TH+qw1KYiZHqNb5IxIPTSb
         T39BC00sx3ZQVT4tg+w+t+KbFJaKrSaUPlgOaeuauD9oBh/CqfFo+vmT9oLdlZ58ebOi
         /iTU2e4X2nb6I+KCrNLG8aDT7GfK/Qw63x55ZJ01KcHcpT7HXSFg67dhtKC4dO8L0+Jz
         0e+A==
X-Forwarded-Encrypted: i=1; AL+hErG+3LUDQJ+LTAHBgSqboJ6NmxwPnQrzTCQt/rRbDJbDbcYxfwkZQpgr+oIDpIiu3jq8OsEyMFKepiLwYw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG3e3lUP9XcyRnL8bAhH5rljohYiIYzKsVFG7DUN2+C8erpqvwT
	v5+KO9LDFgx9lWGgyeHroJXtqw+sS7vlKrptrY0PTC/jjf/1aFhMmson
X-Gm-Gg: AZFdTZdCMTF9aHdOTyKLuBy5WhYOeliKveefYVKT8LWuqzJHL2IlYQ6uaxZMuX5QCOj
	wNMIIKg04LlDRkx/2qKABk4CGBJMjl/Davd3ZVEmXb1YjdBJCemUmjFkkL2lNr9ttsVNrBgCNii
	JYmIhmWbczAarL8MU7HgRjkYUP24F07jtUWab7gPBNfT2+KI0I4k0624Gtpewqd8udZsJnbD90m
	Xtu4pu7YWmT9WGCIlBiNSqhqAk8NDEcLz+NCpMSP08JnGTV4j4LpfOPsOrKmZHZIUr0AiWeRocd
	SR5GhEAWqHDpi1U/ltqLBEWUTDt8acHmRv9Fd3/A4GlD96WAfKrY1LeM3wksiymO5HbW/FH7ZI7
	b8hu4nTbDh9h4e/2u6gQhKaJBdeYaWRz5D5z3u1JidC/p75CUcL0ZogNCu/mDoERZpHbynVIZaG
	OV6td6F7iwnbTGR1fpS0JjBk+P+b57javKLbOMWCg/Qodt5zR5e43FcTr/ySu8KxTw2rH6i9ztU
	hUVn5Wx8X1WUT2f3ZTpGdNBHtp4iIE170xDu6od8VIvu+3BxWncVwP2LaltwQ9pTj6xZoWIZq9o
	QY+6N32Sf6p8upo25ypWZkc4Me36SsDUY8q0ZpQILbT05I0/kbK87Bj7dbn/1ioWVQAvHsBuWyp
	4SOfKVSt5fX4RY4XOam/dJpryPUcidZc=
X-Received: by 2002:a05:6512:3d26:b0:5c3:a7d4:3ad with SMTP id 2adb3069b0e04-5c54dd4789dmr898955e87.57.1797436221742;
        Wed, 16 Dec 2026 07:50:21 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:21 -0800 (PST)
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
Subject: [PATCH v11 02/13] drm/panel: panel-hitachi-tx10d07vm0baa: Convert to use MIPI DBI bus
Date: Wed, 16 Dec 2026 17:49:45 +0200
Message-ID: <20261216154956.405944-3-clamor95@gmail.com>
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

Switch from a generic platform driver to a dedicated MIPI DBI Type B
driver.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../drm/panel/panel-hitachi-tx10d07vm0baa.c   | 32 ++++++++-----------
 1 file changed, 14 insertions(+), 18 deletions(-)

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

