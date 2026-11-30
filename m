Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038941;
	b=Wf/4thVk2rSyGyfrlnW5Huq8TPNJrhtyMCfmX21tl1x+iqf2DlH4FCgvksqNljYgmwrC
	 64h0ESeeaZiw8uOaExbwMitddJmfWoLYiZEuzGF9fr3QddCF6HqcMv7n4i/KWjukEbJG1
	 CoewWXVtGwxPUs3ex4a3omPqMlPmBETJM4W6jrN/HD4PqgwdQ8my+QRLzqzUxWmH/bP47
	 /SJBI4y7y3Mjc/lqKXXhJ5WSXNAJeIPjGyp/nP68mj9PTOeSzwCo4ECmWrJWgwzn5Ce3C
	 Cf/A/KYiRXSKKo1q4zwg3/ZCp5brMYwDluIA9q5mLk3xa89Ta/JQN7Dbbc3hkcFxJrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V5VzmLHkPjNpNkaIRwE8oMnjk71GQQdTGk/Pd8k4Pxs=;
	b=5Ge4ZRZZqYOzEcYCvJ7yR+hZumC0HmkOlFtlOOH7uQKobzpwWf+/WczU8rQKvgsUxzFV
	 +8me/mRBJ3mFON9OHqSKyQ+s5vt7kj6gOHWBXep+maPWs7jI9hKhguQj8aGKoMTHCmrSQ
	 aj8NYhvNOdc7OgB2Y8IxclZKqjGDcpvuw0zBpccbht47rexKCMgKEqTLo2iZoM2F/z55t
	 torT9Y/vCjulecFIMGVqklWQljtgNpYWHlb513knqLzIppVOn5Nv5S/v1ZN/Gq9XInfWC
	 w1lOfoP7ot8Tsp2PRDjLSuurHG05tfDjbJJUBRx+RLSMdKpLwGGMbQDU3tjIMDlEG8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4TCxceN;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86951606A334
	for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 11:42:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86951606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4TCxceN
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4322d310e7so775817966b.0
        for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 03:42:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038940; x=1796643740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V5VzmLHkPjNpNkaIRwE8oMnjk71GQQdTGk/Pd8k4Pxs=;
        b=u4TCxceN8GZ4giTU6+UMa6kubeGN0uhi/p0kKaisyqFRp605QLtJZ+DzCWYFbi+9CQ
         bxGczbHrQd/zBdHCRj6tMB/OkVPQO2FALOlubf8gyx8JA2//735zQ80tnC2N7xqdwdRX
         W64wNtRjrHkVPUSMo9qvKYUEBBxvvhQnbWt33yBhkc0GzlYWNALD7Ps1nMwR49poh4Ko
         jtRcwB5IgRRURnFbMb8vH2qsRBJYeQ8Daw7pX90M5KBEI+3/Va8U5qib3+IlttZDn2qU
         tbcrA9KtzYMJW5EBFyOEEHHW4qVZO6F7STIvolXbOsK3aNaOcuN/623STN5pTSh5hYcS
         aM6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038940; x=1796643740;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V5VzmLHkPjNpNkaIRwE8oMnjk71GQQdTGk/Pd8k4Pxs=;
        b=08paKToQArBL6mr/8dl6rqEG/rvjS42TirrQF78KwccTB5DjcXYiVXyofBrRE6clzb
         K0lAoGTieujLD8m1pNa9tjdwXZh7jg2GAcZ5/64RzKbOi0BJVZAMS0FP1pHLstzUCYl5
         SY6jg4KhqCNkDtMdlj0NdpO4bjnlvKDAQbKnKiv4lF5mx6vyzh8Uv6xJz8bQjmMPIoh1
         rrDk7MSqLJfdbQ4hhiswWdN3fTkY92g93FxQKiUNR8LGqeR1N4IQpxRXQWpaJnfmpAAJ
         +irOWN1oIDOiaJ9MLit0yaE2oUaN6YRNwKEYNqT+vnJLPYYRESRT4Phk8tbeypuHv4Bo
         NDCA==
X-Forwarded-Encrypted: i=1; AL+hErGzZbdvwXyyjD8EN5ucv+0VYQC+p8s+S1juFYzb3YjyQUi7MkfB5L4uyHcG0M8mmGk7ZsyKy3D138KHdw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+dkuwtiO+nfogaP+WYFd+CJusBnClrWemb5UmI87hLfPMHkJCQ
	p9NjdmokeQ6mij+p1xD1k4sQZyOlmBUD8x8LzA30Jjbpy9llz/WMFEef
X-Gm-Gg: AZFdTZcLTF0glJ48/10XzPyLWec3cE4XM+CHDxenpdnvigOIXuprJOdzgjOJx1WhgrY
	7wTWZRNhga21/uxuGTBDCabmRw0ylimYT3nGzdr+z4GcDcwJMEAFeo21K1NPOxxRp82TFXoMRmg
	Q53GeqpyDxhXOVzCGoeBQ2sVXFpPHW1OYHtkuqIWAbv89KEW4BLIUoCr9FoG5sMJkjTOp9KIOY/
	kzGYOMqeetSTf2FT1MbXR8k681zLsONckhEIddwuPAdVN8vqlE/Shc7Hi7QzvWX2/CD257OAczl
	25KGFRF9ijuMXaYAOqjD37h8AvzTF7wn8SClGHphgan2eD7rTMKKUpOiPWrR+GvYebbuLQ68uKN
	6J36F2X88AdP/N6cgZ7vVov7cZmFLJHrsnyTCLnegeDypQ4GHc2nmRGg9QWWyllzVC7oKcFByeR
	PogxbfdeRr95dBD9G/boi/eQRvu6EuUWByenzNKaFKaA4/3EYzJ26rIqtKbvcjL4xXBsavUIvWH
	0XKBXHAsjzlDTJOAQU7kTBEhiYPAzoVd0gV8ns3ty4zf/uVlhRAjVVYEY8g1UN6Zo3s2TwbEJCy
	G9yC9rmE2oqGOXkZkZEyFZ8sprIxquZ+ErGR7UIHh0yAZGIg4RQB1iPN0E2JaQW9Mkyx7R8jTKv
	HfgSk5fHKOw==
X-Received: by 2002:a17:907:d1d:b0:c3f:8c92:3b51 with SMTP id a640c23a62f3a-c513a47e325mr2770971566b.4.1796038939866;
        Mon, 30 Nov 2026 03:42:19 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:42:19 -0800 (PST)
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
Subject: [PATCH v9 02/13] drm/panel: panel-hitachi-tx10d07vm0baa: Convert to use MIPI DBI bus
Date: Mon, 30 Nov 2026 13:41:43 +0200
Message-ID: <20261130114155.72920-3-clamor95@gmail.com>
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

