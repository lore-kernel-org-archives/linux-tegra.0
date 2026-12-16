Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436243;
	b=jz87lCuIPwsKGIL6QoDZrmSSuBO4K6GF7LPPDEk/hph/9jl//6ozAIvQjBduoUDTX7h5
	 y5nO46KlAobbhjhhwFxVwuHQYN3GgVIT2ys65PoJ58kEoF+bqvyTbAgGpoMAzuHNMLJQh
	 0uNpbSOwwvZ1Rxd1PaEWs0Nd663w1aa5byPzfmEjJIT+iDgRopu0PnWCOb4hQTM80p1uV
	 RwDA/23rUCf0sNx1+/nHwhE9GB6gLQ2WQq4tjgqU66aKIRf13yBYJOIeW69bH5DKNaRu2
	 14LE6+ys4LKZvkFlOstvD0YVulNcgWKmDAeABnyxzEFz52cOSLtRVrY46WRDV9+q79w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Za0cu70B/zzyt4Th3ioStBalFHmGRGXE9D0EMstGs2c=;
	b=E+5TVfH7pw6p2W3B97c81cc+Kn4gqMQXfamm2yRFRr2SVdmKdSuPpgOZ7YPX8vFDyuYY
	 Zcv72+EUZEV1ftX3JONXzTvljEIOmi1uXnUpC98PdgXLeVs1LxRxDU2KhUNJdzzhP6cYN
	 kWD+TxysajV7UG+8sKxum4OWd1S26Dto7IsRdCibLsOyjjF8Mgxav8/l1NiQy/NQ4S0Oy
	 J2N9guhtiMvYuxhZiVqyH8Fg0Z5XjS/7sVJfTRwNDGfx/bRpIX8mt+cCieqYGUFQyk4Ud
	 ky0VXCKJ6fD/Z85wmTjay6iOSLzxfBZtWOwdDWEMqWQ/m2aeUdikacUePkzjDAr0+xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SH9K8B9K;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF42860A2635
	for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 15:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF42860A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SH9K8B9K
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b471f641e1so23968911fa.1
        for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 07:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436241; x=1798041041; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Za0cu70B/zzyt4Th3ioStBalFHmGRGXE9D0EMstGs2c=;
        b=SH9K8B9K7Xr1EzIv/weU+wKRvtYzoZytpUqjFdfOZfpErFhvNna7v33XAkuZYWyoeY
         /BQaJ58s3pMebOQ61HtaY9+RzfkgWUcI4lyGJmEc2Etut9rfeeK/mvjQ78DcM7/6s1JA
         BTuZhtMBpFCkpXvp2XbtKf359qqrjILBaz26Ai1uxD3USWpsRK6BJJH8d0SnJyG0+MIV
         R3zrxWzKC9p9NOHnTgtO2o4IKB+7KBT5gFYj9v0Q2OtyWKdgU+3CsPYtCxxy/mrwkgmM
         JdN2W7gJQT4GDkMPQIo8+5q2+wPM+cDtO7jolJfAT3oy68qhF+4dSD+ePRm0w6MOSWWf
         vzxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436241; x=1798041041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Za0cu70B/zzyt4Th3ioStBalFHmGRGXE9D0EMstGs2c=;
        b=fR+eVnLbYcaSzm0Q6/g0zWzs664DcllhuLFotK6QgbJERPT0noW1Sf+b2xwRhYG7j4
         z8cDF64kiqod9QzEE5sahhe1lMoXwDB1OWALqkfGl3HaWA+gsfXRTPzQiPOJVXmZMtz0
         xHBGiEjn4OiYEO17VyvTn7HjC6fBs2s+dFzPpdwmIMSt8XzUopp+ANqBHX+UODgDDx/3
         jQfQNDCov1XlRLZrcP8+q7Pxpxt4AvN3K3Mc3wI0UO9mdbXqnUj6D4bsEsmUtRmZgtyZ
         LN0Qyr8TWmnFrh/7SLDPorE6nzRyAo9sb6rMEAAUv1mtbRVdjd6ekNZqI7hdN4wB73p7
         4ezg==
X-Forwarded-Encrypted: i=1; AL+hErGLpfuYJhC21cw4Fqs+ErHSXzpXdPrKee4cNP79nA7vr5MOenIl8HA/qqZj9dIEAaNZDkRsbsI1Z9Sefw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEwJkQszGQPCyDmWiwbH4TLC1T0Rng6JDYeAqYeMBlX7riO4ZUl
	2kKmmlk2fWcnOAj9K9/u/2UmS5XrmC5LwWbVFN7eLBOBXLcfSrrYGnGk
X-Gm-Gg: AZFdTZfrmQPmyn4xOd+aTktVkgIve7VN/KOs1y9HBDdZWS6ErG4keznq6dhHR/Rag69
	SVRKaMeGFnWMpHL/s9yu6DSXZbhXb0HhlYTxatyiKRiJuMCpBkN3VaN1mgbd6FxwC9X2Qf4pE4I
	3hJI/54G3V8H9Ghh7o1MDqn6uuTp87688ZkAP3ZMv+ozvVyxha6vCVCSsFr8Sr6GWmbOBY/uogF
	uFf+GCLaTZ68s2XfsY5F3EzZOQtI5VfZfw/+4DG9vYHic3ZTgGfKZhs0boaUNGpGMpKz1n7j4Gj
	CjFdkjZPxJFCNn1l69wgtBS6sFAMFHpd7YPytjtCkQPHeV9jgmBI3sWh6GCCgTDyX5CZPaGfePi
	amKubwmNCcNDflS1QpK0DaBiF67o3EonyQp5xl8610DfFV/9g6wM7Jttp2mf+B67qbHloKQflgq
	3HNC84Yq74RO8Y6hsrzhDMWIKpCxr6Xj2Ryc8NN76zB0FHtuK9+E8EMXvaG6OI4ieKWUiFlM1Y0
	cjLQbpfCDzi0rKRlsjWic+P1/IOQ//8yCJtTRe3g6Bhxw2IOS65OXD7WC/nG0SUdEnoDubvcE9y
	AeZML0pSFBnDgtb8gxlWznrLKrhTqJafVbCFDAK50HzHE/bwXV3rgAIaedFIbU5XS6eWENBIbLD
	ZB19AlelEutdQ0/sArbuaGld4/9tXNl0=
X-Received: by 2002:a05:6512:2455:b0:5c5:4dfc:806d with SMTP id 2adb3069b0e04-5c54dfc809amr710855e87.44.1797436240954;
        Wed, 16 Dec 2026 07:50:40 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:40 -0800 (PST)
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
Subject: [PATCH v11 11/13] drm/tegra: rgb: Parameterize configuration based on bus flags and bus width
Date: Wed, 16 Dec 2026 17:49:54 +0200
Message-ID: <20261216154956.405944-12-clamor95@gmail.com>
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

Read the RGB endpoint bus-width property during probe (defaulting to 24
bits) to configure base_color_size for 16-, 18-, or 24-bit output,
returning -EINVAL on unsupported widths.

In tegra_rgb_encoder_enable(), read input_bus_cfg.flags from the new
bridge state with defaults for pixel data sample edge (posedge) and
display enable polarity (active-high), and apply pixel data sample and DE
signal polarities to the DC pin output polarity registers.

Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/tegra/rgb.c | 72 +++++++++++++++++++++++++++++++++++--
 1 file changed, 70 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
index aed9705dbf53c..cf5f948615834 100644
--- a/drivers/gpu/drm/tegra/rgb.c
+++ b/drivers/gpu/drm/tegra/rgb.c
@@ -5,7 +5,9 @@
  */
 
 #include <linux/clk.h>
+#include <linux/media-bus-format.h>
 #include <linux/of.h>
+#include <linux/of_graph.h>
 
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge_connector.h>
@@ -16,6 +18,8 @@
 #include "drm.h"
 #include "dc.h"
 
+#define TEGRA_DEFAULT_BUS_WIDTH			24
+
 struct tegra_rgb {
 	struct tegra_output output;
 	struct tegra_dc *dc;
@@ -24,6 +28,8 @@ struct tegra_rgb {
 	struct clk *pll_d2_out0;
 	struct clk *clk_parent;
 	struct clk *clk;
+
+	u32 base_color_size;
 };
 
 static inline struct tegra_rgb *to_rgb(struct tegra_output *output)
@@ -106,9 +112,11 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	struct tegra_output *output = encoder_to_output(encoder);
 	struct tegra_rgb *rgb = to_rgb(output);
 	struct drm_connector_state *conn_state;
+	struct drm_bridge_state *bridge_state;
 	struct drm_crtc_state *crtc_state;
 	struct drm_connector *connector;
 	struct drm_display_mode *mode;
+	u32 bus_flags = 0;
 	u32 value;
 
 	/* Get mode flags */
@@ -117,12 +125,30 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	crtc_state = drm_atomic_get_new_crtc_state(state, conn_state->crtc);
 	mode = &crtc_state->adjusted_mode;
 
+	/*
+	 * Get bus flags from the bridge state. This is done here because the
+	 * encoder's atomic check is called before bridges, so the bridge cannot
+	 * set its bus_flags on encoder's atomic check callback.
+	 */
+	bridge_state = drm_atomic_get_new_bridge_state(state, output->bridge);
+	if (bridge_state)
+		bus_flags = bridge_state->input_bus_cfg.flags;
+
+	/* Default to DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE if nothing is set */
+	if (!(bus_flags & (DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE |
+			   DRM_BUS_FLAG_PIXDATA_SAMPLE_NEGEDGE)))
+		bus_flags |= DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE;
+
+	/* Default to DRM_BUS_FLAG_DE_HIGH if nothing is set */
+	if (!(bus_flags & (DRM_BUS_FLAG_DE_HIGH | DRM_BUS_FLAG_DE_LOW)))
+		bus_flags |= DRM_BUS_FLAG_DE_HIGH;
+
 	tegra_dc_write_regs(rgb->dc, rgb_enable, ARRAY_SIZE(rgb_enable));
 
 	value = DE_SELECT_ACTIVE | DE_CONTROL_NORMAL;
 	tegra_dc_writel(rgb->dc, value, DC_DISP_DATA_ENABLE_OPTIONS);
 
-	/* configure H- and V-sync signal polarities */
+	/* configure H- and V-sync and pixel data sample polarities */
 	value = tegra_dc_readl(rgb->dc, DC_COM_PIN_OUTPUT_POLARITY(1));
 
 	if (mode->flags & DRM_MODE_FLAG_NHSYNC)
@@ -135,13 +161,33 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	else
 		value &= ~LVS_OUTPUT_POLARITY_LOW;
 
+	if (bus_flags & DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE)
+		value |= PIN_VALUE_BIT(PIN_LSC0);
+	else
+		value &= ~PIN_VALUE_BIT(PIN_LSC0);
+
 	tegra_dc_writel(rgb->dc, value, DC_COM_PIN_OUTPUT_POLARITY(1));
 
+	/* configure DE signal polarities */
+	value = tegra_dc_readl(rgb->dc, DC_COM_PIN_OUTPUT_POLARITY(3));
+
+	if (bus_flags & DRM_BUS_FLAG_DE_LOW)
+		value |= PIN_VALUE_BIT(PIN_LSPI);
+	else
+		value &= ~PIN_VALUE_BIT(PIN_LSPI);
+
+	tegra_dc_writel(rgb->dc, value, DC_COM_PIN_OUTPUT_POLARITY(3));
+
 	/* XXX: parameterize? */
 	value = DISP_DATA_FORMAT_DF1P1C | DISP_ALIGNMENT_MSB |
 		DISP_ORDER_RED_BLUE;
 	tegra_dc_writel(rgb->dc, value, DC_DISP_DISP_INTERFACE_CONTROL);
 
+	value = tegra_dc_readl(rgb->dc, DC_DISP_DISP_COLOR_CONTROL);
+	value &= ~BASE_COLOR_SIZE_MASK;
+	value |= rgb->base_color_size;
+	tegra_dc_writel(rgb->dc, value, DC_DISP_DISP_COLOR_CONTROL);
+
 	tegra_dc_commit(rgb->dc);
 }
 
@@ -224,8 +270,9 @@ static void tegra_dc_of_node_put(void *data)
 
 int tegra_dc_rgb_probe(struct tegra_dc *dc)
 {
-	struct device_node *np;
+	struct device_node *np, *ep;
 	struct tegra_rgb *rgb;
+	u32 bus_width = TEGRA_DEFAULT_BUS_WIDTH;
 	int err;
 
 	np = of_get_child_by_name(dc->dev->of_node, "rgb");
@@ -251,6 +298,27 @@ int tegra_dc_rgb_probe(struct tegra_dc *dc)
 	if (err < 0)
 		return err;
 
+	ep = of_graph_get_endpoint_by_regs(np, -1, -1);
+	if (ep) {
+		of_property_read_u32(ep, "bus-width", &bus_width);
+		of_node_put(ep);
+	}
+
+	switch (bus_width) {
+	case 16:
+		rgb->base_color_size = BASE_COLOR_SIZE_565;
+		break;
+	case 18:
+		rgb->base_color_size = BASE_COLOR_SIZE_666;
+		break;
+	case 24:
+		rgb->base_color_size = BASE_COLOR_SIZE_888;
+		break;
+	default:
+		WARN(1, "%u bus width not supported\n", bus_width);
+		return -EINVAL;
+	}
+
 	rgb->clk = devm_clk_get(dc->dev, NULL);
 	if (IS_ERR(rgb->clk)) {
 		dev_err(dc->dev, "failed to get clock\n");
-- 
2.53.0

