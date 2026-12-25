Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798172532;
	b=Hz24Ef90fNSViQxAaOrAOE7LCP34aQv0O97XzZJDxRXAsc5/gmuy9bugwAUPuHNZ1az9
	 XLsO4brp3la6q4P6/FvKdY+uyw79xGWXYmCDPlJcobEDrysxRGGsO1l9Ctx1dPDfo6urU
	 oIcwdmh4UJl/0n0yItGFCXSceBk+sPKFIH2mYwZUKNyaozIApZM/zZk847F4wFjnmwLQs
	 yoM8uXTEcm2xxWrp/XDdtqV8SPCeOBalnl2KKButaFIsrvfhgcQWm8YaYkGwCGmpwc487
	 Sp4NNN8TAsSPSRoqpMFtav/fD8l3N9VinJIFqafKbo+Uu1tl3XJIZSgoxCNlz+am7Qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798172532;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F2k7837yD39ttMgx0SVHouQq/0pvRDN4SAAKGczMJOA=;
	b=n20fvkzLXJEyKtpqU7VwOtFk2c9Sihg9S/z7DRMKbT1BQmUd4Bcs76GopikTzpME0fKC
	 wWgj2DwU3AiP+ACpnPspFsgM6R1D1Iac9uFacUJPtttHid8AIPR54bksj4xiVb5dArgDI
	 Vy34A0The2xgVK2qycXUButwh3fXlj3SK7GfaW/3m2bCnwAEzCcHaksB5RFDmS5MOpzno
	 Ix1K7FaYVqrdav5zPywnvzDT33Yvr9XdgVb6Fyh+JLacR3eES0APo4p2f6pkR2r98kd+F
	 4/x3mG3BYcJrnHvNs+yIXEbZbJJjAWl6TC3C77ajLW8fcr3uyjhMwm3JsIqlWMBrojQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ggSrj5Fz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78FA060A2627;
	Fri, 25 Dec 2026 04:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ggSrj5Fz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798172532;
	b=kG32ajZXT8A9lOHUjktlSzkQS2jx9qYOGJNU1TrPS0/iqn/dOkaKXTXoP30xtpBXdSkZ
	 JdnmQTqt7HmIPH+jsxRXmkVIJAlFdIP+gYzzEeQc5k2ZVNYsUy61mfM2H8ImSlFI3CjWn
	 eMXfIsHsQ0gSSOrHfHsBb+FNVYhvaeV6GGUlKd4u2rzhOUVyFbU/fj5/MOrKcflGPsV1t
	 102XXNU+iwMuQmIPTl9dCGMAsHjBzLGCYNYfDQckRBITPugXlcHQegT8bzCxPidD8XCA0
	 wpP92cr8l+gHT2BYMYq8KkFkVJy0s6Hkie22kroUKKHa637ck19Pwwu4hp7iVzn5vSQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798172532;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F2k7837yD39ttMgx0SVHouQq/0pvRDN4SAAKGczMJOA=;
	b=lHuNYEETGy/9nazrCLwisxZoz6speAT8RYQ4IfyhhUXxDaE4Bj7ESE8xI5IIINqqJzhS
	 SoHqax2Gq5kHs4ThrHvM2UP6orUgsx9t1h5dT6rRdpWYjuol6C9NzSfEzS1ZLxz04skZW
	 4UJfRbCI/MJfyG3tO7surfRAu354yQ+/ZsblQHx+8CF1WxDjseo3S2wpqMLsIklgLbv2w
	 e7BuM9K5FSrx6aJMLJ50TcMSQll2rAMBg4XY9cqQGmZ0p579fJSCqaXxUBxxHy9PV7JLo
	 tKH2XjSAcf8cPyCCvBbB7h5dmgeqI3+l2INXC6JhwlqXvwNc8qnhWHcfLdJbhNEDaeA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8F1031F00ACA;
	Fri, 25 Dec 2026 04:22:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798172532;
	bh=F2k7837yD39ttMgx0SVHouQq/0pvRDN4SAAKGczMJOA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ggSrj5FzmqtNpqmvJ0zR46Y/nIvbPENBJcjq+/YLKA5WL0HlVshUJ+wh4JKXl7F5Z
	 mGpGNzJzDRVzHQU1Mt3GqkJAODden0fRwZKFCzMkcY6qaowmE6DzHD6VO+Q2Bk71Jl
	 UjvH9C6326YlNLJ0gAPuFOtKz83tD8C+ko+dyLyPrhIk+KgFHvWx8PAOD+mrx6uHNe
	 JjYtGwaJXUrVn8FtiZw64gcxvtVGseIqQA3Bi4TU5r+7SEKQgfpwRpSoluoAF8Lkaq
	 LIdg2FZJ/eEtqAmdLfDTeuA2uGz+maACDI3QZm3fIMMRdGo0ZNhZ8ohpMAmFCzFinR
	 JJF06+jPYvlTw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D95AB57811;
	Fri, 25 Dec 2026 04:22:05 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Fri, 25 Dec 2026 06:21:49 +0200
Subject: [PATCH v3 12/16] drm/panel: set the orientation from the
 connector_init callback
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
Message-Id: <20261225-drm-panel-orientation-v3-12-48775405e7c5@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5941;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=CZzFhLEGDcrAZ7iee7y1Qu94e+sTfCj7JSoPv4JjB4Y=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLe9lO9VTdGS141QuzR79e/TcAjsRAIQSHUu9H
 ZJ9G362aX2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay3vZQAKCRCLPIo+Aiko
 1UbEB/93O8fh3uflQm+cFl7aaem1RcYPK/iJRiOQXAfp1yyrklu/KopZQc1eHpc9Lxa5aPQOW3x
 Qm9elZ1qA203nK8ZWQKXrFx30W41WgEvDbjyf8t/oAGt0hwdHfyxtmRQEtk4xyjhQ5sH9Ptkiza
 iwyxrvz9k63FDGHb03/vs9I2o0KMATRxTthdfRSrb86ckjz3aNI7dYGrtxYBrSxLgIOuBsbI85e
 tHcJ+YjK5puEKHT9lUYenoVbxzBGXa5+5o93U44Fg6ZvhAg0juCEk3N4fvL9ejI1sF5MoRQwyac
 FxsbFMgLXquAOxWAtGgEl63EKxQHxhXd5qDg+SBBjkJdEp5A
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

drm_bridge_connector has to find the panel bridge in the chain just to
set the panel orientation on the connector, the panel bridge sets it
separately for its own connector, and the connectors created by other
bridges, like tc358767, only get it from the workaround in the
get_modes() of some panel drivers.

Let the panel bridge do it from connector_init, which covers all of them
and frees drm_bridge_connector from knowing about panels. A failure to
set the orientation used to be ignored, now it fails the connector
creation.

drm_panel_bridge_set_orientation() has no users left and goes away, the
panel orientation is only set by the panel bridge now.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/display/drm_bridge_connector.c | 10 ---------
 drivers/gpu/drm/drm_panel.c                    | 29 ++++++++------------------
 include/drm/drm_panel.h                        |  7 -------
 3 files changed, 9 insertions(+), 37 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_bridge_connector.c b/drivers/gpu/drm/display/drm_bridge_connector.c
index 924a25d1f460..0f2156e77b6d 100644
--- a/drivers/gpu/drm/display/drm_bridge_connector.c
+++ b/drivers/gpu/drm/display/drm_bridge_connector.c
@@ -18,7 +18,6 @@
 #include <drm/drm_edid.h>
 #include <drm/drm_managed.h>
 #include <drm/drm_modeset_helper_vtables.h>
-#include <drm/drm_panel.h>
 #include <drm/drm_print.h>
 #include <drm/drm_probe_helper.h>
 #include <drm/display/drm_hdcp_helper.h>
@@ -860,7 +859,6 @@ struct drm_connector *drm_bridge_connector_init(struct drm_device *drm,
 	struct drm_bridge_connector *bridge_connector;
 	struct drm_connector *connector;
 	struct i2c_adapter *ddc = NULL;
-	struct drm_bridge *panel_bridge __free(drm_bridge_put) = NULL;
 	bool support_hdcp = false;
 	int connector_type;
 	int ret;
@@ -1016,11 +1014,6 @@ struct drm_connector *drm_bridge_connector_init(struct drm_device *drm,
 		if (bridge->ddc)
 			ddc = bridge->ddc;
 
-		if (drm_bridge_is_panel(bridge)) {
-			drm_bridge_put(panel_bridge);
-			panel_bridge = drm_bridge_get(bridge);
-		}
-
 		if (bridge->support_hdcp)
 			support_hdcp = true;
 	}
@@ -1145,9 +1138,6 @@ struct drm_connector *drm_bridge_connector_init(struct drm_device *drm,
 	if (ret)
 		return ERR_PTR(ret);
 
-	if (panel_bridge)
-		drm_panel_bridge_set_orientation(connector, panel_bridge);
-
 	if (support_hdcp && IS_REACHABLE(CONFIG_DRM_DISPLAY_HELPER) &&
 	    IS_ENABLED(CONFIG_DRM_DISPLAY_HDCP_HELPER))
 		drm_connector_attach_content_protection_property(connector, true);
diff --git a/drivers/gpu/drm/drm_panel.c b/drivers/gpu/drm/drm_panel.c
index ba5c55544492..dd18fba39f09 100644
--- a/drivers/gpu/drm/drm_panel.c
+++ b/drivers/gpu/drm/drm_panel.c
@@ -98,8 +98,6 @@ static int panel_bridge_attach(struct drm_bridge *bridge,
 		return ret;
 	}
 
-	drm_panel_bridge_set_orientation(connector, bridge);
-
 	drm_connector_attach_encoder(connector, encoder);
 
 	if (bridge->dev->registered) {
@@ -215,6 +213,14 @@ static int panel_bridge_get_modes(struct drm_bridge *bridge,
 	return drm_panel_get_modes(panel, connector);
 }
 
+static int panel_bridge_connector_init(struct drm_bridge *bridge,
+				       struct drm_connector *connector)
+{
+	struct drm_panel *panel = drm_bridge_to_panel(bridge);
+
+	return drm_connector_set_orientation_from_panel(connector, panel);
+}
+
 static void panel_bridge_debugfs_init(struct drm_bridge *bridge,
 				      struct dentry *root)
 {
@@ -237,6 +243,7 @@ static const struct drm_bridge_funcs panel_bridge_bridge_funcs = {
 	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
 	.atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
 	.atomic_get_input_bus_fmts = drm_atomic_helper_bridge_propagate_bus_fmt,
+	.connector_init = panel_bridge_connector_init,
 	.debugfs_init = panel_bridge_debugfs_init,
 };
 
@@ -314,24 +321,6 @@ void drm_panel_bridge_remove(struct drm_bridge *bridge)
 }
 EXPORT_SYMBOL(drm_panel_bridge_remove);
 
-/**
- * drm_panel_bridge_set_orientation - Set the connector's panel orientation
- * from the bridge that can be transformed to panel bridge.
- *
- * @connector: The connector to be set panel orientation.
- * @bridge: The drm_bridge whose orientation should be set.
- *
- * Returns 0 on success, negative errno on failure.
- */
-int drm_panel_bridge_set_orientation(struct drm_connector *connector,
-				     struct drm_bridge *bridge)
-{
-	struct drm_panel *panel = drm_bridge_to_panel(bridge);
-
-	return drm_connector_set_orientation_from_panel(connector, panel);
-}
-EXPORT_SYMBOL(drm_panel_bridge_set_orientation);
-
 static void devm_drm_panel_bridge_release(struct device *dev, void *res)
 {
 	struct drm_bridge *bridge = *(struct drm_bridge **)res;
diff --git a/include/drm/drm_panel.h b/include/drm/drm_panel.h
index d9059a9606fc..989e7bcdd51e 100644
--- a/include/drm/drm_panel.h
+++ b/include/drm/drm_panel.h
@@ -385,8 +385,6 @@ static inline int drm_panel_of_backlight(struct drm_panel *panel)
 bool drm_bridge_is_panel(const struct drm_bridge *bridge);
 struct drm_bridge *drm_panel_bridge_add(struct drm_panel *panel);
 void drm_panel_bridge_remove(struct drm_bridge *bridge);
-int drm_panel_bridge_set_orientation(struct drm_connector *connector,
-				     struct drm_bridge *bridge);
 struct drm_bridge *devm_drm_panel_bridge_add(struct device *dev,
 					     struct drm_panel *panel);
 struct drm_bridge *drmm_panel_bridge_add(struct drm_device *drm,
@@ -398,11 +396,6 @@ static inline bool drm_bridge_is_panel(const struct drm_bridge *bridge)
 	return false;
 }
 
-static inline int drm_panel_bridge_set_orientation(struct drm_connector *connector,
-						   struct drm_bridge *bridge)
-{
-	return -EINVAL;
-}
 #endif
 
 #if defined(CONFIG_OF) && defined(CONFIG_DRM_PANEL_BRIDGE)

-- 
2.47.3


