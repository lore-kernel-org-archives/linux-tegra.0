Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798172529;
	b=HkhpR+zefcaowSjxqhZ71YiYWNDXlCfCPsGg1Y8hsWXYgMGHZYpFS/AN77iTB8o5KDmJ
	 anCFuvhUDCr+RqWL5tKFhvk/1/19F+giObFWxSK0vgUnJuBTlWukRlWlnLl0sKrKej2JZ
	 hXolVOIGIHxRxkqobI2VLVuG+iGJx1+/M7tsXINQQBWG7u+BGxlKZn21cW2Wg/yoCLxSP
	 oJIlvWdzN11dEdAPbIAmK+HKdRHkkph01eKvXf3CtebziLgpXHyf/7td2uCEHVmyiSRTf
	 A/2mrhns3YgXMWX4KmUvFDePMOtqqO/mttuuNiF+B6FBaF5u4I8CqFOqP+JksxuidZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798172529;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jxSqdKm8jxxC4qU+49SyOuzJ81Oojo/rlbhdMfeW8ho=;
	b=qivNLvwPeZmzvhucfP7Q67KnuOFpeB/MM5c1pykpW3EMATesmAjZTbRDcK/J3rUhMFPw
	 TSMIWny8ZwgSYzQ0vd7lKtQq9a9w9CSsfENC3iphqaElZWd1Y1YbHhIoyn0AKeXo8/52D
	 ljqISPFuNHsDkFGvY6Cbbtb3GGI+3ZWrWPiqwu7FMuy2XCR+etcBMKaoDPEOYL6C27iuY
	 y/5EbemyhjGzkmCrsxqhoXkfH/TvGT8blnAxi0xy46jqbNmg70fhedkPAsX5TH8PYfjFj
	 E+9Z8SV7WpQ/tAe+NAVEsSVZ4Riad/Diw5HcsaUmv2J6UZIrUOa35yZsL/QgMsfjc7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHon1WzC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6C8606A6AF;
	Fri, 25 Dec 2026 04:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHon1WzC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798172529;
	b=SbqHE08OVA+ftg0muSxG+4lK5HAHPouMnr9/zZyc7IuVcdaPGAHfbYZkabeuxtLDT6zi
	 7X6kYTbSyj19JEe5aGQTfJg1MCGv5YCx9DwoHavceaSxUyY3CRdvUlM7Hk/VzFHHRMC8L
	 s9XFy33fgaM526TgFyzjswQBkmYt6cDunP+4d9ZkjotuCo49/0+g4NDKZcPbh6RByLvEG
	 5POvq9O5mL+FRQaQmUem0/onTR3I2/dld2pxZF4+lS3Au5V73U2VSUZlmnACemmo5jjFs
	 N+8oZQGpHfpGWLYjjYndguXYnr/HJ8YhAsvbYe/YuYsejUbaNvlqaRamlWEuF0Yn8JQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798172529;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jxSqdKm8jxxC4qU+49SyOuzJ81Oojo/rlbhdMfeW8ho=;
	b=BUmg/iqgmRuvUE1Er7urnMBy1YIydJW50R/GVyNfJsJmdOgGNfboheOkm4yPcanGZgHo
	 FIwP/PjfojcFLAkvrIxorjhdpqhpDeBrOR72h+7yTxXmlTcWqRR3S+e2dzg1A+ymEg1KF
	 Aim5I7HThRzVqjBxH/6P4vgrUBUCyYGuD4nUK4LKCzAP2fzBxcrJTZaYK66mxrWxwyJ0E
	 VTF2tSAhrJ7UMaLRsCbRhhDuNTlQ4ryfmdofHdaS8m92lmLq0c5OzrhYC865gYT/jPIRu
	 oDXraw/5kUHI0Ub30KKQEXNOAweu3VZG/dZrjgDaijYjD/J9HuveA1OAPHvTBWXzZhw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 789D91F000DC;
	Fri, 25 Dec 2026 04:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798172529;
	bh=jxSqdKm8jxxC4qU+49SyOuzJ81Oojo/rlbhdMfeW8ho=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UHon1WzCK3AjQx+eQsX95RcS88TzNeCbWdWZ8KI+qbrc4U7O8CzJIbwIR+ibuRKh6
	 wX0dNkjDJm4DeFUwgPyiMvwnP35EpjDmAw2VazJpvkzYcn+u7DQ/qWdqm9GqkqTBV1
	 ip+9P3JUkdmCiwH9RWQHtbO/kDkpkRu5zMf+4gFf9eOrX6xqlBqV43KwQqUdbEu/2Z
	 K/gXewzWNPzsami7+XYM6ddDlM6hsp6hMtnMiERgl1rw7/vp9MGM3JbmNt8Vxd5ZJN
	 wBw+ICCS+Wa0CBAuXTqenYhFNJ7fjW+WQGRAiHsSNL92uZUHMTXJnB3adUZLLVEtPM
	 y29X0hkT5MjmA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E7EDC57803;
	Fri, 25 Dec 2026 04:22:04 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Fri, 25 Dec 2026 06:21:45 +0200
Subject: [PATCH v3 08/16] drm/bridge: add the connector_init callback
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-drm-panel-orientation-v3-8-48775405e7c5@oss.qualcomm.com>
References: <20261225-drm-panel-orientation-v3-0-48775405e7c5@oss.qualcomm.com>
In-Reply-To: <20261225-drm-panel-orientation-v3-0-48775405e7c5@oss.qualcomm.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Stefan Agner <stefan@agner.ch>, 
 Alison Wang <alison.wang@nxp.com>, Paul Kocialkowski <paulk@sys-base.io>, 
 Yannick Fertre <yannick.fertre@foss.st.com>, 
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>, 
 Philippe Cornu <philippe.cornu@foss.st.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Mikko Perttunen <mperttunen@nvidia.com>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Douglas Anderson <dianders@chromium.org>, Ondrej Jirman <megi@xff.cz>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 Igor Reznichenko <igor@reznichenko.net>, Michael Walle <mwalle@kernel.org>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Jagan Teki <jagan@edgeble.ai>, Jianhua Lu <lujianhua000@gmail.com>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Purism Kernel Team <kernel@puri.sm>, 
 Jagan Teki <jagan@amarulasolutions.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev, 
 linux-tegra@vger.kernel.org, Romain TISSERAND <romain.tisserand@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4116;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=beb8rxYYbsq5OV5sJEjulwiJZDNCsWewUCNXvb6WWvo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLe9ilLSsxjyVmgU9PHnR8HbZYloZ0l1rRvBtl
 OKO+uNjt86JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay3vYgAKCRCLPIo+Aiko
 1X0VCACEP0/LyFZ4we95OEJWYsSqmOjzG116w8Wg65n5U0bval/AUg+A9e2yTU/ebOEAvw2tUM0
 bsqTDF/yabTtcruhWRtCc91GKi694MNXCM6EGfQaasAP0af+iJlHZomgMKLI4/hvIw/xJn8NJ1Z
 pDNNX3WvH+/crCns9p749N5bfiTHI27FkHpwaeC0SoGPUYJIX92oYnBd1Z22FbJ1WUBWyPf9Wpp
 h41VY6a8RAw/HnVyTM4h7xqdLBqSIlNb/mXtVKbNncVbxwdIaAJguogPZar26HIrfxXIrXOZfHA
 RVWpqEpuf2dQxbnoZ4n5tWn0A5hW7Jz88e8fCR3Xt+At/hBT
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

A bridge has no way to take part in setting up the connector created for
its chain. Whatever a bridge needs on the connector ends up special-cased
in the code creating it: drm_bridge_connector looks for a panel bridge in
order to set the panel orientation and checks the dedicated
drm_bridge.support_hdcp flag to attach the content protection property,
the msm DP driver attaches the DP subconnector property after creating
the bridge connector. A DP bridge which is not a part of the display
driver cannot get the DP properties attached at all.

Add an optional callback for that and a function calling it for the
whole chain. The function is separate from drm_bridge_connector, so that
the drivers creating the connector on their own can use it too.

Only the panel orientation is going to be converted for now,
support_hdcp and the DP properties are left for later.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/drm_bridge.c | 31 +++++++++++++++++++++++++++++++
 include/drm/drm_bridge.h     | 23 +++++++++++++++++++++++
 2 files changed, 54 insertions(+)

diff --git a/drivers/gpu/drm/drm_bridge.c b/drivers/gpu/drm/drm_bridge.c
index b6cdbc172f68..3d145059439f 100644
--- a/drivers/gpu/drm/drm_bridge.c
+++ b/drivers/gpu/drm/drm_bridge.c
@@ -874,6 +874,37 @@ void drm_bridge_chain_mode_set(struct drm_bridge *first_bridge,
 }
 EXPORT_SYMBOL(drm_bridge_chain_mode_set);
 
+/**
+ * drm_bridge_chain_connector_init - let the bridges set up a connector
+ * @encoder: encoder the connector has been created for
+ * @connector: the connector
+ *
+ * Calls &drm_bridge_funcs.connector_init for all the bridges in the encoder
+ * chain, starting from the first bridge to the last. It should be called by
+ * the code creating a connector for the chain, after the connector has been
+ * initialized and before it is registered.
+ *
+ * RETURNS:
+ * 0 on success, a negative error code on failure
+ */
+int drm_bridge_chain_connector_init(struct drm_encoder *encoder,
+				    struct drm_connector *connector)
+{
+	drm_for_each_bridge_in_chain(encoder, bridge) {
+		int ret;
+
+		if (!bridge->funcs->connector_init)
+			continue;
+
+		ret = bridge->funcs->connector_init(bridge, connector);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL(drm_bridge_chain_connector_init);
+
 /**
  * drm_atomic_bridge_chain_disable - disables all bridges in the encoder chain
  * @bridge: bridge control structure
diff --git a/include/drm/drm_bridge.h b/include/drm/drm_bridge.h
index a22a0bdf3251..8e29961e20ef 100644
--- a/include/drm/drm_bridge.h
+++ b/include/drm/drm_bridge.h
@@ -881,6 +881,27 @@ struct drm_bridge_funcs {
 				    struct drm_connector *connector,
 				    bool enable, int direction);
 
+	/**
+	 * @connector_init:
+	 *
+	 * Called when a connector is created for the encoder chain containing
+	 * this bridge, before the connector is registered. This lets the bridge
+	 * set up the parts of the connector it knows about, e.g. attach
+	 * properties.
+	 *
+	 * The callback is invoked through drm_bridge_chain_connector_init(),
+	 * it is not tied to the bridge being the last one in the chain or to
+	 * the &drm_bridge.ops of the bridge. The bridge chain is locked while
+	 * it runs, so it must not attach or detach bridges.
+	 *
+	 * This callback is optional.
+	 *
+	 * Returns:
+	 * 0 on success, a negative error code otherwise
+	 */
+	int (*connector_init)(struct drm_bridge *bridge,
+			      struct drm_connector *connector);
+
 	/**
 	 * @debugfs_init:
 	 *
@@ -1488,6 +1509,8 @@ enum drm_mode_status
 drm_bridge_chain_mode_valid(struct drm_bridge *bridge,
 			    const struct drm_display_info *info,
 			    const struct drm_display_mode *mode);
+int drm_bridge_chain_connector_init(struct drm_encoder *encoder,
+				    struct drm_connector *connector);
 void drm_bridge_chain_mode_set(struct drm_bridge *bridge,
 			       const struct drm_display_mode *mode,
 			       const struct drm_display_mode *adjusted_mode);

-- 
2.47.3


