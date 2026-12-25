Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798172532;
	b=yW3Z33jYq/kbaeoh5hFGNONMzNUkuSMzAEf3DODbITlLdVwMRoPDn8SObPgEUdsr0wm+
	 NYw29pOgjVkjv5yyljgYj0UsxHvXrtf3g+N0d1HhAfdjAB/DDpSZKY3PjLvdQkucaKpIo
	 eYc8my2U+x7I6Q6sSm54bCS9yr3zmIvwfp0am18qhzsgQca/PbKfXKdJsQ4MV21ya7l6t
	 q4SsBsuWixAfnxwwG61P7o9acN4hrMxvBIDoXfZzrsjO0Wgt8DClo+hxfmVFkDLAQD8R+
	 HduOC3YzL2tMWRa0tGNps3Kd/jafEWetU2goaMsPbZgQKS6mwlK3RIE0cnwHF46xjPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798172532;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=K4yjgB27ZBzJsrQ4Er1QUMyATrOE+iVGjd1kOVxy+Lk=;
	b=B3VDCaDpGkDaza/MqnfOtYZFK3nGBwhhgOkiPcGYF3oYfN/VkPcMp3l8byK7TT/rms27
	 d2f/AtkR5pWFRGbXBOJ75Ep7S2+r3D9SljlRhAciqZ3xvEL9XLoziB7C5y5a9QPbceumJ
	 3sAOS2eYdso2YCC/pz6Zx+mgdEM7H37sGeIYbxiGQl1Bn/AqxOjEx+FuuyPm6qgFYTSHr
	 1+oy13sbar52G5NoVCsu+45hulMQqeWj9D4ccK+P7a+YLj3R/XbHJSdboXzoaKA+pVmm1
	 ce+S28Zab/rPu5flQ5L65emK1BeGqFl7GNF/k6ZyPsV94Re0TKssvJ/TUOObwWEAQyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQ51JEpd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A89460A2628;
	Fri, 25 Dec 2026 04:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQ51JEpd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798172532;
	b=A41UddMkDUz6tehJXyqbWUh2tU8Y3H1G/EOWtmjEw4ZJUYc3jDly11ttL9+zkb+rQYqt
	 jzYVv81fqEWVhep8fsJEjx9XT8BmUNhYLMBk+L3+HoY9DCE5jUM6FdXqk4fpYa4QydNej
	 bgww3TgY42MB4MC2GGwHmOOha3fDWdP3vlKc9OUptumnKiRlzTCDs1cIcGNT27U6VU6WR
	 6s9L/vLof26Q5sBmUP8aVQT3yn7z8lqYGMTBnVEcoqIA8xLJiuiR7A9AzjROM4NyqF2zR
	 aCwxeOtGsRKxO1dpCYXicvLwLbwkniv7KnWw6c5JyPHTPMRjfceKnWguU7dsyv7/bAQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798172532;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=K4yjgB27ZBzJsrQ4Er1QUMyATrOE+iVGjd1kOVxy+Lk=;
	b=QANosY9jd+kLy+rRNL60Sh6zY4NKy4zHhpUqSLOZk6c++vyAEiUWVIYnH2/aImpobLYd
	 w7bHsQaWDtMZGt6onoscAoKdsASZ8cWQinAcA+jPNWwvz0UnDIxoRraQybY5ttwO35Xig
	 kij+aDMCQOrE3cnGkQnTwAkgTqUDs3///pwYe73ENF93kjiB28sG05YwglMyLGvNIa/00
	 NWaV7tiTctFOJhkvZGEL9dYYuxpa1NRZLdcHTeXnSuRQgRI5NuN01HD8mNKwkMjGANXoA
	 zDy72MIQCaZJMoiEsrAQc0T7J06qRiIa+EvDHqamqeLvboa134zrXT64jf3FriNBHwg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B86211F00AED;
	Fri, 25 Dec 2026 04:22:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798172532;
	bh=K4yjgB27ZBzJsrQ4Er1QUMyATrOE+iVGjd1kOVxy+Lk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kQ51JEpd1qM56nzRU1bg9oOnRMo3SbT+9NEgsWFFWrnCOlX9qOJngpcZJEOx1QHB4
	 CvDPPZtS1BEqlGc2E0YUbC4psemQbMV6GYKwJqpk5mQwiPEhLm/vHJGkzoY31rCFmj
	 v4xD2IQvJCml1bIcx8701J8IHucLKu+/zeStZhabkOQpYK+7ZuBE8d6pz3U7sLwtbV
	 j/y2nSuL6H46EuMPYIe/jF6+o5lTfznmAJOD7FC1H8ncrzAvGyDWENEe4UXZmQM+Nn
	 WBgl2Hw5FVq8aV1MtX534FL4TyDKDXQL1rs2FNhnjYvAJ22pVyDPdaSewu9XNb+TSk
	 BR6pZoYVdnJvA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DF37857820;
	Fri, 25 Dec 2026 04:22:06 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Fri, 25 Dec 2026 06:21:53 +0200
Subject: [PATCH v3 16/16] drm/panel: remove the get_orientation() callback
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
Message-Id: <20261225-drm-panel-orientation-v3-16-48775405e7c5@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2395;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=g9khi84mUdO9gfS/H9P3m4CIPGigtBWZCnDlS2ozNfs=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bu+4zKTJ0Ix+kbN8pUz9Lj2Sn1qHGB2HzG1taUr7INH
 69oVWV1MhqzMDByMciKKbL4FLRMjdmUHPZhx9R6mEGsTCBTGLg4BWAiAnPZ/1e/d2SbybE0eLv/
 tICPb7svZwvu3nIg/VSM543e/fu02GSa1E9Hn8zuj3k274ZQ1a2tortiFaYWJZfZfpziHsX5mCf
 6z8fqaCfdyTLVrs8P7pybOf83d2cg877mCpaPUvM9Zzp9yFIKXj9fuNh61+LFu7vLdvszbM+9Oy
 f47FS1r7I3T08OFnnlyVBs7d80MfgFc4+CpPfGz59dpb5M8bzIdW+2XznHxvrgBX163IZhZytve
 h20EPi5XMM7OsKq7qSX1O3UJzckfhZfkFhRtFZ4T7GMAde0L0lOfDdfGLHrFGRUBClr8Ow6t18r
 9VDLo9K/b3hYhPM/+8X0+ahJdGoFeB0LnKfw/p6JqtEKAA==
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

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Tested-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/drm_connector.c | 9 +++------
 include/drm/drm_panel.h         | 9 ---------
 2 files changed, 3 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connector.c
index 2e88b5677313..80521030c77f 100644
--- a/drivers/gpu/drm/drm_connector.c
+++ b/drivers/gpu/drm/drm_connector.c
@@ -3276,13 +3276,12 @@ EXPORT_SYMBOL(drm_connector_set_panel_orientation_with_quirk);
 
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
@@ -3293,9 +3292,7 @@ int drm_connector_set_orientation_from_panel(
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
index 8a72c5d5b5c6..214e042cd0b2 100644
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


