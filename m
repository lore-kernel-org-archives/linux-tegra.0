Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797432495;
	b=PS4UaRgqbd0t2A4ZOpctTH/DYjwpx65Ks3KNhB/N9NIyd3+nmvC4AghAull61v2rtV/a
	 wvpW0QRMXzDhucrSlOcHUHvbTR4HPh6qnAqOXy5mXYYHkDJNm1ZvgYoLa9bctTIImdQSK
	 /BIgPuv0kA8W9x/e0XRridB2/FLW71/KNgqlFp+xU27wxDmhxfuTXj0ZhQ8hIDy7G4suR
	 CLjUg6zsbTwd6LPFSKzSAbocgjN3ezIp7Z/yo7qEPgdqNRy2Xvz/Y/wtAv+ViXHQkTmr+
	 fGGjcvLYPqseWpW0E4HeICQOU99dwXvKjw4Y9IGPSR1tpwiGfwW6dMrvlaZSLv+QEow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432495;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=m8VV2FpmUwMzzzKviG+CT8W0I4Fwk9oChPOPxZnWx9o=;
	b=kmP6FwjXpnTahiuaA2FDmDMzqYWVS6H6RMRLh3PMSjmz4uZR+Z4aiRchTjFuzevzqnac
	 9PTjR+YWHxrzvB9RtPXmHUP1QiKP6Cor0Brb9ZZGW7l4s3YkrgNbZYqABrXdNv60nGrnk
	 x+b77bFa6tApzdqbhj+zlFyuAP2+I4/z+UUevWfEo98wNvi3MjF5JVZ5R1SbOwnWkPTd4
	 2XFG0x72bWDJOLPIMX+FJ9BebEYAr13/RYqAX3wNCyJ3DIXISjSF9VE4nekL/sd739srR
	 fRpucm9/hR7R4Rn/4SF++qQUKzs9cWtI1cO+MzArFJQ+g52h1OtAllBWFMQs7BAa8Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYTRIxjk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C473D606A321;
	Wed, 16 Dec 2026 14:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYTRIxjk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797432495;
	b=IeKXBX9TW4DJg5uT0z4bbwQIU2gMjhljm2rPim24LKcAvtBWnMeXqE9koKZaRIYUTOiK
	 MPBh8JlMwE3sReqE2R5tzZXBzb8LCcPxKwEvj2PW+mXtKGQlbHb9zFKjnBY04/v3I7H+Q
	 /gbZJGSf/33CvC7c6AmPHXaxocZUAGCMeZBdYDhq8z2RNFBCvb6UnFlWKndoezJxYF9HC
	 FL32aK2suetFIAMtFIJe1q+MOLGsDwzO8Zc3PEPzzERMLvyQZG5tgRw5dKj2xK/alJwKn
	 yPqai1UJj4H1pdVT6wlZMK0n+EVLKsAVXJJa502maH3/H5z1Ed26YZbKxWHg3qgXVfQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797432495;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=m8VV2FpmUwMzzzKviG+CT8W0I4Fwk9oChPOPxZnWx9o=;
	b=sXUXSEXGu03Eqq67o6hs/ZoKkbGfmxSKwtn043+sF/rljBP1LCMeLkHYR84+H6uP9cFP
	 lhuxa/9FqTGf4pJhoWmefi2zJzABUumBpoWDWqEbeJV9Zd/g70akoZCDQVT0kONasbIu/
	 AwK13Ly9J48lIxgJ8Xp7jiBLT/qYw0DbyR2GeCr/sVgt53tPTnAL9mwaAL1mYKgGQVUhY
	 q+2gz/n4JWDxrS/g09gBRDyLF3xAwVP4OCfpgLl4XrZ4L4NChjYAhF2kUf8wgMjGImmYy
	 QQzq7Ptk0dqgOVtHZ7gqStzGuRVVTSecgexFmg1szbA4cVBOZ49DMQwNl/XUnFpNgnw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 040341F0156F;
	Wed, 16 Dec 2026 14:48:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797432495;
	bh=m8VV2FpmUwMzzzKviG+CT8W0I4Fwk9oChPOPxZnWx9o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YYTRIxjkFylhP/IF2BlZIgWa8bqLN4ePd4pWrjae1/wcwGqTEz14fdDYeuH4RVSu8
	 7Blls/Ki2csD/aQpffb71dAyriceQ1rKcRk7BaLedVcFs4hM+KbwbQ5o138ZB/kr14
	 4jc1U6Gkp4LgsMbFJWhASI6o0DX9O/t31bXxA4e1HljLekqpoB+eyArAfguTR27FeK
	 AiU+cv8Fw/XYm9Im6eaxNCoBcyvpGPaoABMOSmg8DEyO5uIksCtdIS2w9knLQH9QtO
	 OZ3rw2/BVr1FJmN/etSLz3EIgowRNT9MDkC4YmBELLKTnsNLIOQmipPoxa303nhx8S
	 vXbzxp152YPSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AB56654782;
	Wed, 16 Dec 2026 14:48:11 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Wed, 16 Dec 2026 16:47:47 +0200
Subject: [PATCH v2 11/11] drm/panel: remove the get_orientation() callback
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
Message-Id: <20261216-drm-panel-orientation-v2-11-10f900a0d5c8@oss.qualcomm.com>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
In-Reply-To: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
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
 Purism Kernel Team <kernel@puri.sm>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev, 
 linux-tegra@vger.kernel.org, Romain TISSERAND <romain.tisserand@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2228;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dUo4buO4s3uve5Ns8Hr9rPdy2cQ0dlAB930m86Dj3Po=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIqSmmyqK22ucaEZKkiUDo7itK/TbNPf1LZXb0
 C9mPzHraTuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayKkpgAKCRCLPIo+Aiko
 1erQB/9ugyRpBvIHA/Rjfwy+ETDBloeSBm09o3ua7r8Lga58HBE+HJ/GHRhkbIcfzTqS7YK8Pcm
 0lOemHP5qKLveP9mbknW2ssNGeQzPsIU1GzK80r9kqUlJm+d+k1FZIqjj9uDZGEf6HSuOgZlgrj
 BSmfCtlGREtQKGmqPsOH8cSCTlMck9aQdnKH7Bfa+EJ1DhdDWmPHHbF6wHL6gcP8u7c1J8pG8h6
 A4A5qGaxrRh2+u5yHKTNqxdOxCAtiT2vnpVaBQFHQqNAqTwYaOv/XllviwxyFOm3yCQXtku7ySL
 a+UDG7pzwZAILfDPSqnYlR1+RmKOyaWl96kk0t//eiLdzoXE
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

All implementations were copies of the code that lives in the panel core
now, and none is left.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/drm_connector.c | 9 +++------
 include/drm/drm_panel.h         | 9 ---------
 2 files changed, 3 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connector.c
index 91a0d4ad409f..39655dc4a4ba 100644
--- a/drivers/gpu/drm/drm_connector.c
+++ b/drivers/gpu/drm/drm_connector.c
@@ -3387,13 +3387,12 @@ EXPORT_SYMBOL(drm_connector_set_panel_orientation_with_quirk);
 
 /**
  * drm_connector_set_orientation_from_panel -
- *	set the connector's panel_orientation from panel's callback.
+ *	set the connector's panel_orientation from the panel.
  * @connector: connector for which to init the panel-orientation property.
  * @panel: panel that can provide orientation information.
  *
  * Drm drivers should call this function before drm_dev_register().
- * Orientation is obtained from panel's .get_orientation() callback, falling
- * back to &drm_panel.orientation if the panel doesn't implement it.
+ * Orientation is obtained from &drm_panel.orientation.
  *
  * Returns:
  * Zero on success, negative errno on failure.
@@ -3404,9 +3403,7 @@ int drm_connector_set_orientation_from_panel(
 {
 	enum drm_panel_orientation orientation;
 
-	if (panel && panel->funcs && panel->funcs->get_orientation)
-		orientation = panel->funcs->get_orientation(panel);
-	else if (panel)
+	if (panel)
 		orientation = panel->orientation;
 	else
 		orientation = DRM_MODE_PANEL_ORIENTATION_UNKNOWN;
diff --git a/include/drm/drm_panel.h b/include/drm/drm_panel.h
index 23170f806ded..0e208a68d056 100644
--- a/include/drm/drm_panel.h
+++ b/include/drm/drm_panel.h
@@ -121,15 +121,6 @@ struct drm_panel_funcs {
 	int (*get_modes)(struct drm_panel *panel,
 			 struct drm_connector *connector);
 
-	/**
-	 * @get_orientation:
-	 *
-	 * Return the panel orientation set by device tree or EDID.
-	 *
-	 * This function is optional.
-	 */
-	enum drm_panel_orientation (*get_orientation)(struct drm_panel *panel);
-
 	/**
 	 * @debugfs_init:
 	 *

-- 
2.47.3


