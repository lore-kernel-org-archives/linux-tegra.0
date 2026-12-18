Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611160;
	b=mysvnvuyFeMY8EkO3es2UARMDMY4seIbO0x52Dl4kEYxcOxIIrUYITuS8HLNek7xXbXL
	 1rv2Au31tAWeiNo08way6tceaQ1Psy8R1msSbSPo75QGPA/7Xm0r2l2YWv8aNgkt3Ns8R
	 CUtDdzfL6OYMP5qLMk2U+VJyQuXVSduPzKHE/brx/noZCTFgDIiOubuVsIwASkPEMLeb4
	 v2aYr/l0QzihORsJgNMAw8z1MN2WMAi77LZ0QV00soRJXKuMdvH1bYwqTBxH/PoVLUG6y
	 4g9LzVAPN+ZbAUlwdEfx0Z59wYuYaEa7vlNyApqGve2hgSY0/DtEPBZmt2jodGWDeLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aUMVHmDc9vXAWQTwo23ZuCyFdNZxnO/TaJq5E7uT7Qc=;
	b=INdn4osiRKaCQoiC1w4k4G/ZK0ZJx7Mpc0oTxKkLyHckTc629PZ4Pe89dPhbqFjeaH1A
	 vX2tKY0RovDIfdULRr30EQk7f3EWw5BzwWKozFlLZJijIykDTZnaYdhykl0jBRbAlbmxR
	 byc1SZSuqvc6ij/M8zX/rPt6IylWPXgUqPhWPHeLTNb9JxEAV5JSUy3d1wXfhrVTK7Yho
	 0OqEIrIG2fxYfuUXwXdJFSn07ktCKqzFaoZzCoN8eEZucpZc1b9d+1OFiqbZBrS6ZH5WY
	 XTRCTbDI6ccE9ai9Hik/Hc45xHXwCQWxehWCCo0T2P1eAiv8kztSCsFClbGagn0EOQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HhZVzxYQ;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33A1606A32D
	for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 16:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B33A1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HhZVzxYQ
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so19055641fa.2
        for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 08:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611158; x=1798215958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUMVHmDc9vXAWQTwo23ZuCyFdNZxnO/TaJq5E7uT7Qc=;
        b=HhZVzxYQJK3hk6jjAIoyGjDXZjUHPUv95IqEFzZqJRmb7RsFEQ8QHkYgE49rCZqFcA
         mf8N1baMIQN6NjaeqrJ5PHrPlym/WTOU9xkWM4oK+cjMjR21IPNfVYcJiXPCk27BBs07
         R+t6HwfKaGEabix8t5VSbOPnNuw9r3SV+fx9fmXRRnxb0h8ObuiL/tpwnNXw5/kqmsiK
         CfYTim9gRy9atoBKEqzeffFhuiz9jzdvcnUxJBoqWf9Z72ig6e0+WAfp8e0qso/+THb8
         BZf2SBsnm8/4eaDMr0rd34/lYCRles5+8TCIh7yCEU/+xMV/qBlBo50TGrroG1QLFO3D
         BRiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611158; x=1798215958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aUMVHmDc9vXAWQTwo23ZuCyFdNZxnO/TaJq5E7uT7Qc=;
        b=ivRJkJZmrNZi62cDN7eGJa3QXOjfdWHCA1EaZjBeP0xP130ZXfUJYq6Mg36fRSKsZb
         kAZRShKLUHwhFONp7Xe3YDYmTZZjn3HrK1lrtGWuUlAfoQqB5f8twY2eGZWjwHb3mgcF
         k2jxWEBzHbqdZV/B60k5780z7WcP6jQ827twwTq6VcsPHP98iRXSGVRZhh0Cp+jE/qQw
         f/e1G8/JwJ8XYForPHg6uCxtY5L2n5XrGfJFb+WGSv9NITi3kRx1qCLCDf4wWFndU9bh
         +Uedp5WthRRCFcGrGNGOJ9beFygj67MNhtjkrpPmjL22Bf+KoUS58/ErZvAP0bcLktZe
         f5Mg==
X-Forwarded-Encrypted: i=1; AL+hErEYblXR+ZGwI79VOUiOxSEgYkam5xs6lif39s8ypexmGRqPMtLOR1CJFYV4HVGmiil4zkbq+XNCINv+ig==@vger.kernel.org
X-Gm-Message-State: AB4q+uE0dNNgSPji34q9enC/QsJrbVCtp2qDE1H+gOVpoeaoPZLGvQy5
	N9o3dSpNlbR2XjKzZwbWZKZkvLTWS5Fa7JdLcshGK22svgL77ns33UbH
X-Gm-Gg: AZFdTZf+E3f20HknLTJYVaWpNKVkjpVgrA91noYf2bayfvn4cw4sTZZvDBTaY23MChU
	D1wbeQMUK0GqWoWIRJOeA7c0nCBE2J7Ee3W0FmqcScgedxDuFjSr6KazsuqDWfJ1x9Dpm1fArhr
	UCNlHo5ASBOiDox6hr9Q/ucAGCu2SihTy5EJ2iJi/936Dm622g2TrGyLT5r9r6qvTE2tJuxsMP5
	YKMZQr1WBcLUMHwF73bva8Y99OqW1NBbtcFJKrZqDzq0yyU6AiMYlsuyjZWt/5AZ4rK2m8igZr0
	uJATEhRR1zpnEeROgFvA4PPfvjZn/N+/DN0LLsS/wguwVvGtnmGVB1qizQdnIvuBVD0XkYnW3kc
	0QJBZWye+coDZ8ALBy3VoRr5AXJvfsm8Tj4UA3G7VSbc+JeoOaLjbmKL/WanN2XDSnfP0hlbIvC
	bIWVAuWMV+M79woCQH9E4v6T/buXnn5NpiLOdLHEJRS4qb3WH5K70MzFQYgY00ADajc425y9e6l
	Sg5+K3wWx6ZoirrL6en3/wwJ7ufJ/LLTi7LNf7SNMkKEvlMnaDSYx2K6OE7W3JEpsQ0rWrde4y3
	tVG3/32dcHXqmTkp35IlPrxncNMR4G+hwkKMLP33NtcsZbbZQtyfErXIGvpsNxMBrbj9VzH4CHa
	Kwd6KOcZzI6gk3JdaMMS9001Ca+xo0g0=
X-Received: by 2002:a05:651c:a20f:20b0:3ae:25c8:dc78 with SMTP id 38308e7fff4ca-3bba63cbc31mr9788981fa.22.1797611157623;
        Fri, 18 Dec 2026 08:25:57 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.25.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:25:57 -0800 (PST)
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
Subject: [PATCH v12 09/13] drm/tegra: output: Make panel parsing configurable
Date: Fri, 18 Dec 2026 18:25:03 +0200
Message-ID: <20261218162507.144870-10-clamor95@gmail.com>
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

The tegra_output_probe() function performs panel parsing unconditionally,
even for devices that do not require it or that handle panel parsing on
their own (like DSI).

This causes devices with dual DSI panels to fail, because they rely on the
OF graph to find the secondary DSI controller, whereas
tegra_output_probe() treats this port as a direct connection to the panel.
An example of such a device is the Xiaomi Mi Pad. Make panel parsing
configurable.

Fixes: f00b9dd579d0 ("drm/tegra: output: Support DRM bridges")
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

