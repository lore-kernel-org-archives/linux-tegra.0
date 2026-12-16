Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436240;
	b=xgCV0caqixDSyhxwY4tHsYQ1oU+q1m/OpI9x/y6tbJqYSH4TRCRRhFJ0jNc2wW6/oyL2
	 gUx5kKeN4tc2+UQQmxJtwkt5oUqQiHneB+3x5Ft5qnnxP+N6aPWKv3TcGjUZ530KuPH+O
	 CgBaaloTpNFkjUe5S80Qd1HtO5z1Aa4/0XGTqEXHKC1x2oovKoFBzr/csSvOMd8cOhljR
	 w4aYFuRO0BHa3ALkEO44/PgGFLkLgD+ls7mxDmSYWWIOP3Pq6DpV+TQ3H86qIW0dN25sc
	 6wZhK1j/sPfEcv3uU2kpkIvTrlaGZz6A1VwVb6MIJrxYJ7h5UdFqaVGrdI/lj6qsMKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2CPA1tlmVmcPtqbeGjigfSzGeK6DnYtLxvlzMmX1hlc=;
	b=NWiRn2vF0YaZ6yuhu3YgtYcKFX+JQau8uIGQHhbkwzZu9XVO8r+0zZmQu3dKYuYBSS+C
	 JiZAquuSPebd0kmXVRhyxD+KC1ZDAj+ARfAsMw15mX9gPFRAJobEgWQ3wEh6ktm1C0cvO
	 PoWAA8kzx1PM37AhcLVSHCe0LSZsQ452pcxt285ZXQUurdivvhOulJCcLpHu9vrzxd2oR
	 hDI6mJfReVIkeatxgAtUM0tXujHQ2BPJqlR+FigY0nN4BoUt7DM4Tp6sultIYWIIwkpOZ
	 +5+qhPNgjJ9CTOIEqevdcf9XwCYdlevEp8dFM8RerXnYdSWr0/2NVPWojr7RmWJXTHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ximJ4Xr8;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A99606A6AA
	for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 15:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A99606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ximJ4Xr8
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5be4fea434bso156003e87.1
        for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 07:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436238; x=1798041038; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2CPA1tlmVmcPtqbeGjigfSzGeK6DnYtLxvlzMmX1hlc=;
        b=ximJ4Xr8JUnxdu2IVUtA7md9B2RztVvRIGDBMc9Xp68ro5y/kSIeqx2yd8r3z7S72F
         HDT+QOstAB86G7+X2MiSBhChjMozwEadKEUbBxelvCuOhbCc6Dk14iubFxaipjcAV2t3
         w5uNPbyyM3ljEciiDezIZA+ooaT7KxlIINhA6RBx02V5i42g1J76QW6Z4oJmtvgdnMZu
         2tnH2PpFA0bx4xEK2kAKB92Po+NiS2ilHLtM6aO+LeSovaYHLRBRfG9gLUZ6TNK5z6jJ
         2eeixtG9QbDf8nGB567egM0wy8hCE+g1pb2S1KrCGkguJpv9GHOCyR23JG5i6Z2OXeyJ
         KkAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436238; x=1798041038;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2CPA1tlmVmcPtqbeGjigfSzGeK6DnYtLxvlzMmX1hlc=;
        b=Ms2AFzpgCwQmHmN4jaQJ6tOAlSa64DCinnm1lRmeX1cM4mmPZ7s3UJKReFJym6+rN2
         LpMV4L7xs2b9Gynsu61BAGDXfrKb8ABz3CIeXUCC7SMtOplIqYiCfHVyDWgGWYrDefU5
         WcAyCiOEPTiz3swwAbrkwcHlCh+Z5+tEHym9CeQJB0YBYDUQDUFoqmbP9sz/LiKZd5e4
         9nLgPHyKOtnWS7bUZhudEQfQ/tpcHWmhIeK+bGfjenl2SRlJ+WwVnSQD3dZ37uMZRH8M
         7zcbqqGnUKdCvTyVsJ1AGK5W4UdjuEcU00UNkQ1YPLpv9wr1C13hGvyUuvMJfNdjYb8C
         0yxQ==
X-Forwarded-Encrypted: i=1; AL+hErEGtEJNZB0gWNgLIEknoABIrjOsUt8fO6l2W0n0cIMCXCGB7x5iv18U9bo9aW6Cf5F1FlrCRqCBB3DWBA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE0KP165WbIZfx3il4BxlgC0ndBi+xhr4tr9Y214LGxUIdmn85m
	AF2SioarJZTQI5y6Auh7e7SYmYiaKWnOvgrvcTYMyK+UkO9Sy3rr8QjX
X-Gm-Gg: AZFdTZc2ZNmQQrizePI//IGCt7qZrGPd3D72DWgcy4rbsMafMyweDqcolai+3ad1RjZ
	Mcy3AaCokZquSsEGFrSauxOBbQAt1oBhnwbwoeMT5hUKZckSjS3ZdXne7C42VA4s97MnSIJKbVH
	6W+ziFfsQlBZT6QUqWSEutjGxULpk9Xx9LI5s0/jVNd5Ly9aVooZq+R2TR/F8ZTQc7o7IwXSQEr
	tSXp2pd0y/wZn7+oKZ7ZN47KZZ0YNgVk4kRXFnypzcw5Q5pO4RNYZU2CzZ1gLsJtumaqWZq96k7
	CAk6+TF6YZgdTeLkVR01dmeMB5KrNfnDxG1ZX7fz0u04EE6eKNy/FfzznlNmXPqgXEtFvek6pVU
	a45kCDhTUIjlsyAZmYvyKdGbrhzOXUFcuCkza1FmcY3nhDBd4x2oxA2Vo8uZahXBIOqKPaR1OBF
	ObcwHrCnBsRnt0cNGlZCMh5ajS7WLPw74i04EPML5v5uDP1s2ZhfZ0k/+hzijPLwfQbOsnfylAB
	32ireLzJ9vCpjeHqIcEEDXrOzMoKUUPLfZvoZKTrMkAql6+DEUT49z/8b8yf3NoGsLxb09EEbuG
	2KMuXnof0k26WVsiYfZ/GgsnOx6Hw7PJgI+6AEBPXjGZmI1sTRr03kBnXt1MXtD9cTgfu5P4n6n
	F6vNcJCZ7+DBGtO1m6WmvpqWT3p/34iU=
X-Received: by 2002:a05:6512:609a:b0:5c1:57d2:354a with SMTP id 2adb3069b0e04-5c55551524cmr81906e87.18.1797436237899;
        Wed, 16 Dec 2026 07:50:37 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:36 -0800 (PST)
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
Subject: [PATCH v11 09/13] drm/tegra: output: Make panel parsing configurable
Date: Wed, 16 Dec 2026 17:49:52 +0200
Message-ID: <20261216154956.405944-10-clamor95@gmail.com>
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

The tegra_output_probe() function performs panel parsing unconditionally,
even for devices that do not require it or that handle panel parsing on
their own (like DSI).

This causes devices with dual DSI panels to fail, because they rely on the
OF graph to find the secondary DSI controller, whereas
tegra_output_probe() treats this port as a direct connection to the panel.
An example of such a device is the Xiaomi Mi Pad. Make panel parsing
configurable.

Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/tegra/drm.h    |  2 +-
 drivers/gpu/drm/tegra/dsi.c    |  2 +-
 drivers/gpu/drm/tegra/hdmi.c   |  2 +-
 drivers/gpu/drm/tegra/output.c | 52 ++++++++++++++++++----------------
 drivers/gpu/drm/tegra/rgb.c    |  2 +-
 drivers/gpu/drm/tegra/sor.c    |  2 +-
 6 files changed, 32 insertions(+), 30 deletions(-)

diff --git a/drivers/gpu/drm/tegra/drm.h b/drivers/gpu/drm/tegra/drm.h
index bc720ae8d95e1..e53fe68161cb8 100644
--- a/drivers/gpu/drm/tegra/drm.h
+++ b/drivers/gpu/drm/tegra/drm.h
@@ -156,7 +156,7 @@ static inline struct tegra_output *connector_to_output(struct drm_connector *c)
 }
 
 /* from output.c */
-int tegra_output_probe(struct tegra_output *output);
+int tegra_output_probe(struct tegra_output *output, bool get_panel);
 void tegra_output_remove(struct tegra_output *output);
 int tegra_output_init(struct drm_device *drm, struct tegra_output *output);
 void tegra_output_exit(struct tegra_output *output);
diff --git a/drivers/gpu/drm/tegra/dsi.c b/drivers/gpu/drm/tegra/dsi.c
index b5806a53e75ac..6d6adc485e51e 100644
--- a/drivers/gpu/drm/tegra/dsi.c
+++ b/drivers/gpu/drm/tegra/dsi.c
@@ -1617,7 +1617,7 @@ static int tegra_dsi_probe(struct platform_device *pdev)
 	if (err < 0)
 		return err;
 
-	err = tegra_output_probe(&dsi->output);
+	err = tegra_output_probe(&dsi->output, false);
 	if (err < 0)
 		return err;
 
diff --git a/drivers/gpu/drm/tegra/hdmi.c b/drivers/gpu/drm/tegra/hdmi.c
index e6620a14c39da..28262526584e3 100644
--- a/drivers/gpu/drm/tegra/hdmi.c
+++ b/drivers/gpu/drm/tegra/hdmi.c
@@ -1855,7 +1855,7 @@ static int tegra_hdmi_probe(struct platform_device *pdev)
 
 	hdmi->output.dev = &pdev->dev;
 
-	err = tegra_output_probe(&hdmi->output);
+	err = tegra_output_probe(&hdmi->output, true);
 	if (err < 0)
 		return err;
 
diff --git a/drivers/gpu/drm/tegra/output.c b/drivers/gpu/drm/tegra/output.c
index eebf0ec0eea0a..d7d7f6ce0a8c3 100644
--- a/drivers/gpu/drm/tegra/output.c
+++ b/drivers/gpu/drm/tegra/output.c
@@ -93,7 +93,7 @@ static irqreturn_t hpd_irq(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
-int tegra_output_probe(struct tegra_output *output)
+int tegra_output_probe(struct tegra_output *output, bool get_panel)
 {
 	struct device_node *ddc, *panel;
 	const void *edid;
@@ -103,31 +103,33 @@ int tegra_output_probe(struct tegra_output *output)
 	if (!output->of_node)
 		output->of_node = output->dev->of_node;
 
-	err = drm_of_find_panel_or_bridge(output->of_node, -1, -1,
-					  &output->panel, &output->bridge);
-	if (err && err != -ENODEV)
-		return err;
-
-	panel = of_parse_phandle(output->of_node, "nvidia,panel", 0);
-	if (panel) {
-		/*
-		 * Don't mix nvidia,panel phandle with the graph in a
-		 * device-tree.
-		 */
-		WARN_ON(output->panel || output->bridge);
-
-		if (output->panel) {
-			drm_panel_put(output->panel);
-			output->panel = NULL;
-		}
-
-		output->panel = of_drm_find_panel(panel);
-		of_node_put(panel);
-
-		if (IS_ERR(output->panel)) {
-			err = PTR_ERR(output->panel);
-			output->panel = NULL;
+	if (get_panel) {
+		err = drm_of_find_panel_or_bridge(output->of_node, -1, -1,
+						  &output->panel, &output->bridge);
+		if (err && err != -ENODEV)
 			return err;
+
+		panel = of_parse_phandle(output->of_node, "nvidia,panel", 0);
+		if (panel) {
+			/*
+			 * Don't mix nvidia,panel phandle with the graph in a
+			 * device-tree.
+			 */
+			WARN_ON(output->panel || output->bridge);
+
+			if (output->panel) {
+				drm_panel_put(output->panel);
+				output->panel = NULL;
+			}
+
+			output->panel = of_drm_find_panel(panel);
+			of_node_put(panel);
+
+			if (IS_ERR(output->panel)) {
+				err = PTR_ERR(output->panel);
+				output->panel = NULL;
+				return err;
+			}
 		}
 	}
 
diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
index 40a02cf5939aa..227a178f761bd 100644
--- a/drivers/gpu/drm/tegra/rgb.c
+++ b/drivers/gpu/drm/tegra/rgb.c
@@ -236,7 +236,7 @@ int tegra_dc_rgb_probe(struct tegra_dc *dc)
 	rgb->output.of_node = np;
 	rgb->dc = dc;
 
-	err = tegra_output_probe(&rgb->output);
+	err = tegra_output_probe(&rgb->output, true);
 	if (err < 0)
 		return err;
 
diff --git a/drivers/gpu/drm/tegra/sor.c b/drivers/gpu/drm/tegra/sor.c
index 061c5dbb738be..ebac9068b670f 100644
--- a/drivers/gpu/drm/tegra/sor.c
+++ b/drivers/gpu/drm/tegra/sor.c
@@ -3803,7 +3803,7 @@ static int tegra_sor_probe(struct platform_device *pdev)
 	if (err < 0)
 		goto put_aux;
 
-	err = tegra_output_probe(&sor->output);
+	err = tegra_output_probe(&sor->output, true);
 	if (err < 0) {
 		dev_err_probe(&pdev->dev, err, "failed to probe output\n");
 		goto put_aux;
-- 
2.53.0

