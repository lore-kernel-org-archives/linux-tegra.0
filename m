Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733713;
	b=su0ecti+SPaYu6tAQEfYgprnURvjNQBpoLQlmt4Kciq3ShUtrZfrblH7wJzRFKOG1XRA
	 0xvT1HVYNPb3jlHGrbYN+nmzaY/hCt24Q9zll6kLiJyZhH6xiC8+0u1qn4w55+YOefomh
	 03yG8CX5etBXDJAUOWCJdc2r0E7APOpc5pN4gzpaB+W8UHjV0P/pYUTfcUysri52USlRi
	 XnxLMK4QSv0R9oJzFt8wp+mB2e1RXDjgqXs9+QE3Rci4IDIqT1+P56qVUrercLsT9wCUT
	 B9/FQOgB5EUcHdKarOXa+MOfq8xLxtoVzS4gelWbuVYHms1XJvz/k0O6GBx9qd/x4tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gHiiSrkEhnQSpV9IaTv1vtM7tLYXaaBZHf+tMgfOFbY=;
	b=erQSaheshHex0i82sgaJyiI2a37i0WbyimHsdaZ71T+VbBLl7q8Pi4VQUHNFl4vmv1MJ
	 W8fynbOW6eN39PG2ZithwBu/5kbx7m18EVwGbOWbSwyMLJisRYOwD9OgvrRcBFIfxbzGO
	 Ufck8NHw2PW537JADrfOuNG4XZ1nhOtac01wc/+QlmZNUaJ0Y/Hf4b/CfDo0BKlykkrs7
	 4qrrAdcsgOPTID/KYjvlH9V6i8WzRsKWm7Gvironu4hI2UrSxPXpJomgvc/TWqgUxbQ7r
	 JczSASsC3/4FNiFc3R327h1iXQV3y/TsRQ8q05rDoRBipFLH9Jcfb463DLOywru6Dww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tI1Au0td;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CFC606A33A
	for <linux-tegra@vger.kernel.org>; Tue,  8 Dec 2026 12:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48CFC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tI1Au0td
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c521de65d01so140779366b.1
        for <linux-tegra@vger.kernel.org>; Tue, 08 Dec 2026 04:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796733712; x=1797338512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gHiiSrkEhnQSpV9IaTv1vtM7tLYXaaBZHf+tMgfOFbY=;
        b=tI1Au0tdpDANaMfmBlv2cgTHDE+iYdeXDnscdYhnefynxMPVfNhYmlLMyWTVoymX14
         W/C+Gnr+iNOqrvC9AG3+oLbs4JKYWOcUCg2moQ7FofQTMyfY/c/JqxPBGS3Kb5t9AZtf
         QjYiv/TDis5O4ThwgGyxEV84U//2GfWrTpSOO6OEH9S2YGFOX+xBwRYl6dP9pOSQ9d3J
         FdpyySdtxdSg/6CxcXYW1bH8v7cZMls7ZaLWm5EXGNwzAbKQ7+cdJtnS3uMHqV3Gkje6
         EkxH4OqMMODoED8dUqKGRGhlt849PgZMSadQ3gzMm7StHFLqvnBCCJxydYRs29Obk8ON
         Gl/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733712; x=1797338512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gHiiSrkEhnQSpV9IaTv1vtM7tLYXaaBZHf+tMgfOFbY=;
        b=OeTBi9KpvIBOe1nZcOB/bHxYAgozl785wvJSfPt4eWCWqnVr3ZFSNaP2+FMcp0Hf/f
         bEzBbKR59VaqSD52VAFQ7Cp+StUMy6wV0EZ1y4kmNmMBZhS3ZqiHyakAh81Az4OMquQX
         JFzTljskupD3IWkMzWIMIW3YMJd0gU7rVcgzzWEq+CMEo62qmHHQlyij0IBamcRSlWDG
         aWfHeosG+jQGXQO/1VG1KI6JwX7YnRDWpJ2g7W4nilSxvL44vKVbRIMH8nRuUAwzrgwZ
         NDZ25U8s05mMaU9q31JX3UGC3gI1LI2Owr0fhbF6hNfbxMrLbcXy8z6uSME4gXNZkVHG
         izEw==
X-Forwarded-Encrypted: i=1; AL+hErGtyioAdCHB51UpMUO+aEXu+z+3Luyuh2K9OPc51iEW/bnKhrKEGA0b1wrGKxkCmCIcllMzqocl2zlp3w==@vger.kernel.org
X-Gm-Message-State: APuU4Z8pPhUSONjGg3OrweN2p9s45WUAFt2f/TeI71fK+JyDx1VfrGg6
	N/whgvpjCPRas1bojGAKJnQ9jW7OXuZZMigt0uX1ptW1wP7SXBiTCJDh
X-Gm-Gg: AZFdTZe+i46GdIHPetGvxOP24UfwKR3jPIYE/i0zmcBFq/dSWEhSFa8Xlhw5HtKKCio
	+PPkpma6vJPJR9mfZnnI+2N5JQ7vPXIJAb5Yu81PG6wNvOCJeGpOqj8BxaWVjm69n8GzA7/N4gy
	LNEeC5zqlysc+PgmhG5P7UL9P2zxX+TbbNd4AFhk4eiCQZc+oEqqzA5KmzUqZ0uqkZaCTNKpOj6
	Bh59PcwG5AbwFrpEsJLuuc4aWyo8GtIEYPASwQReWK5IBMbMWE2BTKOp0WiHRsx9peoM1Yn7YI4
	V+2NjnWc5QVd5vdFSXXZoOefjxdfVbm5e5RWyFOziX8WlHISFcP+yICY2cW5nSXQAPyT/q469Xx
	oCMZMVbgxl6BgrL1MQY9RZh13I/gAOFpbdLAyxHTKPxLAMHRHufCxzYC4/07saLbaUuD7IQZ1Ij
	saZ8jdp2btB9GvAqiK5F3iRJImp8/sNQZ3XtAoEqrdpDAZoXNNPzPHj6vbGERil14wD4HRm+3VL
	eZB42CGnJqj78X2NCnwWWdH0dgXrNknJfQ51LWR3G0DiRGk/JCivUMKeUD/8nh27FjWlnqWuh1C
	FbFRV1pLoix3soD+/sMKeXjfcwYiGp+Wd3/sd0FB8AlnjEOE7RlcPE9yAqzxq47T8L+eqSz6v+M
	SCoLERon8xQ==
X-Received: by 2002:a17:906:3b52:b0:c55:8c17:379f with SMTP id a640c23a62f3a-c558c173e0bmr47455266b.2.1796733711585;
        Tue, 08 Dec 2026 04:41:51 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7624sm513146866b.5.2026.12.08.04.41.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:41:51 -0800 (PST)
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
Subject: [PATCH v10 02/12] drm/panel: panel-hitachi-tx10d07vm0baa: Convert to use MIPI DBI bus
Date: Tue,  8 Dec 2026 14:41:31 +0200
Message-ID: <20261208124141.181932-3-clamor95@gmail.com>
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

