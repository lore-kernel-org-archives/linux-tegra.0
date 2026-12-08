Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733717;
	b=uiHHt8/LiJkkRxUtPiQTjyv6VCpLo7fdSlytt40ovg8hwhx6fsym0S5CGoCY1V+56TMn
	 pLNYyIi/nf+oihLJIe040Ai8vUvi1adscxJhLexY9GZT8ulN6P6uIANOSipbdvAhQrtA/
	 XlEU52P5ynHRv7tHO77W2XqbN1vAv7u1HPpJCBsm1ara9Xoee9UXEo3sdmkJgSEzGK0qQ
	 x0YWrwEpjhl04XL0tmtX3pr8bpgAHrpPyFcClMd1jCPKH+lBIB7sgdcx06RqwTyl8Ef8g
	 zezyS8Fs/tnCtgE4zzsrvkKvtwtNGcCKk1p8QuH+xXpA4CXBmpqXjt+gb6CvnK1VcSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b9Gwm2YQJQO9pNF8F0/iCgF3GCpKU0JSC09B8+3Q+eE=;
	b=MR7JQmHHk6QSZaYJyWDOqARQOsRQrp0BNNoHIk4b/b1FVivJHtNYPIHgSSq09WpycGUy
	 UUdenWHBfkpxD4WtZWBp0p/31NdlMHOkya0DJbIzxYZmounsj+ip72c+rgtU177y15e+m
	 srSijWmUyRlwqvD0yrhFT4MSvdSMOVYVYpBxSH2rWGQZhywAMOEkFxCC7MkVPARxuYYh5
	 05eJkcsxb3yphJ98m8BHhY2m+zh5zjOkAwW7T1PuI/+VpqitiIA75o8kHLO+do4EHmSLz
	 H6PC3hq4LF5KCvVNyO2qDQ4dvyUfov9ajqDOXpqM5NQlhWszYaYQXCNSQDScl4mtuSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ih6YeXUH;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A74C7606A33E
	for <linux-tegra@vger.kernel.org>; Tue,  8 Dec 2026 12:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A74C7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ih6YeXUH
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5276c2a802so367526966b.3
        for <linux-tegra@vger.kernel.org>; Tue, 08 Dec 2026 04:41:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796733715; x=1797338515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b9Gwm2YQJQO9pNF8F0/iCgF3GCpKU0JSC09B8+3Q+eE=;
        b=ih6YeXUHYilJcB3fYmAZpa3ZMx95TCF1uPOLIrjDaE6vUxzFZDWpVR3RYaD7Mg0XPl
         K66tiiYR49ANWsvDzw6h3HZJNtC2OxHgXGdRracTMsLh5udotQlKGKjsQXwE8t986ILJ
         u89gRWV9GI/GnYfoypTqRE5OUttDn8H5wgzOytglmC8BoMgnCfBy3+g+tpdzoqanMFtD
         2D6fMnMD8yp2yQDCu0cXGHozd9GCzbQskPsqqZaecUbGFT5n+7dxyukdI8dlitZU19T4
         0tudCWtem+dsOQGdIWpxaJwxeWpwDiBiMQPrcF/vk9cb63uygjGg1R7JVyk6SwGmR3GG
         a20Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733715; x=1797338515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b9Gwm2YQJQO9pNF8F0/iCgF3GCpKU0JSC09B8+3Q+eE=;
        b=rNUBwZODPs7aJGd04DldUBnJrpYiakqwwgPqVhYAgwsqeKU5oAMDom9+9x3HtENDL+
         mlH8zDl+t1abTaUTjwzXJz8BVCf6XNCMEH2EwDMR+CaLNDTI+Q85DuNCcst14RaqZran
         303MfvJC1XsljFkTHwo1jRknV/Xm1piAX1zOLW35/DF9b5E+ngMuWQ+Lrlrktjs3hJBZ
         OaqRJa010+4q6KNlSV2mYWkYUJCTwnqsMn7B1Dk7V5PF9s8xbZ1D0+gtpWTCn9z5Pwm7
         +Uc0iEuhK39JBSiIAmb2wFfet1Q+pAeU9+FspyefROevr4OwCMcug43/MnbSu3CLBnXj
         7RMw==
X-Forwarded-Encrypted: i=1; AL+hErHXbprB3+HDco/wwjYGXavY5WBkrtHzpKP7lGV0iCPWThA/d3YircJpK+n/n5jHWo5/Hnt+RDMUeV6Zzg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8nZLqbFc50T/7yILvPlU1Poz1hcMtomMYcNMCSB88jtp2RF2NX
	7WXj2HQCoMwBGqneAkC2gl/OUJB/D56nJLVNRy6gMzG22h5xw/lb48XD
X-Gm-Gg: AZFdTZf4aNOPnVSjNWKQpj4QFnOSe95vzipurV/37M1o+OCr2XkQ8xTwMLNHiyvd7e1
	S33+zHaNrO8N81KwRqQ3iYQr0onRubMdTAIo7kkk/WHgi8iCQVbWvsVcOtK2TpmeeoYlKePo2+b
	3SsKbb5nX2TnJ+uVHzxgqd8H/lTfmdSpLtWaTfI6TWD9+htMu3AgT5+sqe13ABHLxKC+hA7Ywkh
	a9YG9argyPgLmiokuFEGryhgK5pP7XaqA0mm4cF2DzgMUq6glKQ2X7whXzAgbZW03mAsLWjYKh2
	nkNM9PfcNLoZOgmD+pNUKhPawN3PgSVE9t9T5KPzLyygLLdCQRaasLZ/lMFMxxp6QXn6jJnZXz0
	IwChEMsIhH3xfRY2h5hcqUgv6PWqTjY3FDiVcMO3u5T0AegRt+jj58qKepaniZpSFtkq76yS2wo
	TPGWYTgQrbgk7mR/BsaMEnN13lT+uVcQEA056neTDxlOyEtH/d7hUWG5UCv7WWDe6+FYCDgxtHE
	nAxUdGixh7hf7JEzT7NGKhXumT5bD0dq0yoZQyjnJMnYgVBcWPTi0mSwxllSGVd0+bDdTt72aqk
	/qpCfcsvyf3jBIAwcvaYyHE5pdt0cYFrvKTEF/XsZbatc0TSnxADjo0FZ7+chtAongF9Cddcsne
	lcZqIEo2QJQ==
X-Received: by 2002:a17:907:d03:b0:c41:7e99:c6c2 with SMTP id a640c23a62f3a-c52624d3410mr958303866b.44.1796733714666;
        Tue, 08 Dec 2026 04:41:54 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7624sm513146866b.5.2026.12.08.04.41.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:41:54 -0800 (PST)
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
Subject: [PATCH v10 04/12] drm/panel: panel-lg-lh400wv3: Convert to use MIPI DBI bus
Date: Tue,  8 Dec 2026 14:41:33 +0200
Message-ID: <20261208124141.181932-5-clamor95@gmail.com>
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

