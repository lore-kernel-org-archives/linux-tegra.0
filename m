Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611175;
	b=VsSyEmwZ8raAaXqR/A39bUnfaV2LceH5Clzj6trKMPta3MRUBrLTojU+D7pubcloIc3I
	 3RNNJbmdmHsF/qa5oDEKKd2wMo827hFpOgW0EyJs6SEr55pMQelb5431/phBDHbqdaxJN
	 sXOStNOo8HerEPFTs/0CEp0TNEAdJMmLV5OZIJSGH7RZ2yb6t6M+h5IAnua9vMhJgYrAN
	 ZwYMHrKhhzS1447FrvVAAhuMbC3MbD/58eoKEas72oWpK3dPyZ52EXYQHG3DZZ9xDwC93
	 5+3py1mMg4ego8e4kQKq1FtE+AGTJdG+NnH7HBoIGFVcTHYhOEdu67sSDvFZvYkV6Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XsKUAMIjNDpAS7V6t5qD8dzCqCzsjSsPYZ9DQswNS54=;
	b=Ecl4KPOTLOqS6ejI9Q3hM6kPv4AE2oCw2nKR7F8n/KlYNDvbunyTIHWCuYf07e0W0mMX
	 hgr8kmbidoIAKa3SFgvnWF2/cTIPoK/tu14l8xRwht4L3mALYKNHiFZF8vp7xM76z/N27
	 b/VdOH8V4n3WHVpcxFkvzagB5+OrkbKrV94tozv1eMpWhUp8vORC8eHcqKIP2HSB/8nqc
	 sDk0F211BX2fOjXN8OWVr+4lMk2SrVMDJJhHq1NiiltPZXqXZe/1dXMHa+pf2PUJUw2sY
	 98tq2X+770TvobDbKSY9LOc1RkYVhMQozrsPFjVJ9AUGWq71avbCxsq9TIUia94d23A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGrdLQ3J;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868BC606A68B
	for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 16:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 868BC606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGrdLQ3J
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3aff83e1c17so17601131fa.1
        for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 08:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611165; x=1798215965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XsKUAMIjNDpAS7V6t5qD8dzCqCzsjSsPYZ9DQswNS54=;
        b=lGrdLQ3JlBJ+7FZ0GivAQcwtzmknaMUjvDcKzQXrfRH0rqfp/6TO+VQ2t3lIL7cp6y
         2zVsNjlKAqo6LASEupSW+yl9rpPtQOHs0UrEhS649+/vd+Bb7nJecFasBRVWS+nivWLH
         1Em7qUiSTR8iU3Zd+LRkFfMHImYWtA0PWIGoF+GO8bRD/TZ2XmLoWSIr11ArFiHReXrA
         u0oDTmLCnxarRnJxEAMuXAP8VNA4xwpJGoaW9Xsq4eJinQeEQZW309/CUZo8wR3Gczfs
         B/9DZirfnlyxlxjLmQBGePr9OVksuvqyldNgZyfexsAOajm6LSlGxQfII/0JVxbLifZl
         LPPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611165; x=1798215965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XsKUAMIjNDpAS7V6t5qD8dzCqCzsjSsPYZ9DQswNS54=;
        b=qm4fgQkCOuP68nlkLe+OXpXpTp6LRekIzeIpcEACRomoGRa9LGUl6zVYlFwR0Dv4w3
         P8WOucoOrRS2Ls87jDdD7d2Grev7oBOuQ0u6blWspbW5sgesftMP4u16WE3aR4HyPd4s
         3qm00RXoubjJrHrLrIdkXLcYA56wzyH7YwqtpYi3jwLp7hZW1s9BNLY/9FD7g5edy/LE
         6U6oU0EwwG//EzmmCX+DmahOsjOqXA8Y1Um/nQJL/V7vx2TklW4dOfqAjzg9r2wEWLPi
         ttPGLzk4WIjkBU/QSrMPTQZl+zfIbIhcffWnVLEbwBpas8tGywHldRcxA0KaI7Kkv94X
         ReAQ==
X-Forwarded-Encrypted: i=1; AL+hErGIPgTkXPxhH+nw0ZLLWBDF1HDFz4KdtTSYX4gpeDjd0r9jIoyYTFdd5FeIePzKXv/nE197fAR+uJWbFA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEWPYQJpzeevr9Z0gjiXv8oBZIgTgcgL58pStYWHp7bgdTB1+xC
	OJ8/785pjQes2+2RBDHe7Na//JbZ77R/y5KfReZxdTqXhzF8OqA7TJ/e
X-Gm-Gg: AZFdTZfn1cFWgl6SBo1ykk5q/dalw792H2d+42x1I2k+P9AYgDpu/EH1dl0aTkpwqjU
	qGkdqdV2Mp7tCETjuHP42eMZylmOEe0YOO4BW6QbAQCfuJ95pTPZBv/2Fb+ZBXJycK4tuGbFnwP
	rwwx0Y7g5YSpTgenLlCnUmmNmzi898NVpLajAWPJnrHc1xUtLJVD7OONZV+0W0vG7Z03pYyJpCH
	poZ7p9nSESkB47kztZZ+w8bpyK+Y9+dy8w2UQD1AQd5VRLwjgsdv9/T0xoOe9VvDdGA0tG5AMTM
	AR7k97M3+jL0nUlWAuh5ILLf42G3AO5U26HmNObdHhU80nWPGV2HQ1pr7RanOFBNDM9xQW3Wq/V
	e83uoKiXX29Ucsv7nZ7Kum9Vy30KbBftTrWHOm9rYMOsHM1Qxi2BGjYt4pYgKu9LjsDECSu+XQB
	HtXE7QHcsvhZ+tqGPp5swRCYZfjmcDEenfvMQ1PudkZLskN6nQieJ8nofUFRw1c/Ijtnl3db8wv
	ATOrMHlO0gIk9qAihpR0km5yzQG+1qDDV7gqoJo0eCOUetpjkb46pldWiEKlPxLlGHp9Rpy7V7J
	Wi2phlX9p92M0h10AUZSt4ZDM2241xUDAY3JEsu9sQwoiLshqIdzQSXX9qI7+osUOvE9R7i8E7h
	cs314qLwHCHV3honEUV/Se/yWoGjAO2KV
X-Received: by 2002:a05:651c:a1a5:b0:3b0:22b1:5f5f with SMTP id 38308e7fff4ca-3bba270f3a3mr14992151fa.2.1797611164564;
        Fri, 18 Dec 2026 08:26:04 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.26.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:26:02 -0800 (PST)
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
Subject: [PATCH v12 11/13] drm/tegra: rgb: Parameterize configuration based on bus flags and bus width
Date: Fri, 18 Dec 2026 18:25:05 +0200
Message-ID: <20261218162507.144870-12-clamor95@gmail.com>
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
 drivers/gpu/drm/tegra/rgb.c | 73 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 71 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
index aed9705dbf53c..5b173295b7818 100644
--- a/drivers/gpu/drm/tegra/rgb.c
+++ b/drivers/gpu/drm/tegra/rgb.c
@@ -6,6 +6,7 @@
 
 #include <linux/clk.h>
 #include <linux/of.h>
+#include <linux/of_graph.h>
 
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge_connector.h>
@@ -16,6 +17,8 @@
 #include "drm.h"
 #include "dc.h"
 
+#define TEGRA_DEFAULT_BUS_WIDTH			18
+
 struct tegra_rgb {
 	struct tegra_output output;
 	struct tegra_dc *dc;
@@ -24,6 +27,8 @@ struct tegra_rgb {
 	struct clk *pll_d2_out0;
 	struct clk *clk_parent;
 	struct clk *clk;
+
+	u32 base_color_size;
 };
 
 static inline struct tegra_rgb *to_rgb(struct tegra_output *output)
@@ -106,9 +111,11 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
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
@@ -117,12 +124,32 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
 	crtc_state = drm_atomic_get_new_crtc_state(state, conn_state->crtc);
 	mode = &crtc_state->adjusted_mode;
 
+	/*
+	 * Read bus flags from the new bridge state during enable so hardware
+	 * polarity registers are programmed alongside the atomic commit state.
+	 */
+	bridge_state = drm_atomic_get_new_bridge_state(state, output->bridge);
+	if (bridge_state)
+		bus_flags = bridge_state->input_bus_cfg.flags;
+
+	if (!bus_flags && output->bridge && output->bridge->timings)
+		bus_flags = output->bridge->timings->input_bus_flags;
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
@@ -135,13 +162,33 @@ static void tegra_rgb_encoder_enable(struct drm_encoder *encoder,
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
 
@@ -224,8 +271,9 @@ static void tegra_dc_of_node_put(void *data)
 
 int tegra_dc_rgb_probe(struct tegra_dc *dc)
 {
-	struct device_node *np;
+	struct device_node *np, *ep;
 	struct tegra_rgb *rgb;
+	u32 bus_width = TEGRA_DEFAULT_BUS_WIDTH;
 	int err;
 
 	np = of_get_child_by_name(dc->dev->of_node, "rgb");
@@ -247,6 +295,27 @@ int tegra_dc_rgb_probe(struct tegra_dc *dc)
 	rgb->output.of_node = np;
 	rgb->dc = dc;
 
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
 	err = tegra_output_probe(&rgb->output, true);
 	if (err < 0)
 		return err;
-- 
2.53.0

