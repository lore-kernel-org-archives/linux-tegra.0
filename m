Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798172533;
	b=1KU1XOR4F0OQdCGQdR/1bKT2Ns+Q0KXDNKRVOuUDf5bKqAMxv2cQEP77YopcxCZ07iSO
	 CCQ2JIDdvLTsRBdETsrl+VHYZBie+fqmLRwDXWXRdj48/w94iYv6Q8aL7fQUyMTN2cSsH
	 Pf1yBGxL4SbEOxgNBOxsKp6MIfoCpuLLYdZKbAXulQXDM/+V7hR7yv9YJjXPbAgxnmT8Z
	 uj5a8saXsmZai9mBTh5tNFuHLNuXU1erfGX33q2oQFs22s2MEoDHgj0Jmd3WhFkhTGmId
	 bib2Q91ZTnOlIRrMyCPXKtlI+HuUF/c8ygqmLcYpt6Eddd+2sIG73j5Nn0M9iy8r6lA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798172533;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6L/Ivd+QN6ABn7lrlsLPmvCgk6agsMPaEf6fv9dPrZU=;
	b=FfsD3Ox8YvsMRl/+cOfeMbFj+V5Bxo41DM8T0YUnGp57NLfoxI9xJHPZln6DNoE2vPCV
	 nHh6qp07C6UtPO6j9EZh8KeJj7uCjOIN6c2ZhoMhIzbYn8fI7aEOB2IdXxzH5bksLi62H
	 4aaFQGjSSG2odok1aMFdG5DaM2YvtC9ebgkmXgHEbkoDyCTGv1g5+eNP4MwExBecKnD3h
	 K1IRkiWaOswmKR9WNJirzsTFQ+uoBXml2jw0ZCT5gtaK/kPCnnEgSrGBea7QBdFBJdvXJ
	 scuQ6dxPJsibaEtu27x7DJE9cCX0E6nRHpuBWihD9hkUCtWbdH1ye0gZ+rev5EmjqGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SdojA65o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9480E606A68D;
	Fri, 25 Dec 2026 04:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SdojA65o
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798172533;
	b=l1YlniGThyQvkCueG6nK3xVhT8Z8OrNtiipthOPkRThX64xP7k9aB9P1TsfKONFUDWsy
	 hwneeMBxGoPPmKcXIlSLlCUsNy/5SHH4wbBx0Mnb8tzcW1WAfa1h58XwVldmgzTUcfjBg
	 aFpa2/0jyUSde8RhnGSrz6O77dzib79gsT3I68sXA5M0yUZ1q5WwNgCMSX47cYoGpM9uc
	 YR715IK6p5/scWh3s22E9fg8gj0qYkugZ5+sDfYnCveGXZqoh4mh/z+O4HPKXnY+fbpAG
	 iiahQs1ObRI8hLi3aoUD1avMIOYnxOTkGePoZ11WibatmRl+UChd9NFT7DeeTRRrQ7w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798172533;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6L/Ivd+QN6ABn7lrlsLPmvCgk6agsMPaEf6fv9dPrZU=;
	b=bZzIO5MMgGqOfNDwtIFfJrir5AWKx6c4b06rlBUfsZgXfU0K6gt1bBrhkGwyocUwlZQh
	 cJZTiJf+nVyAphjFVG21wkj7rEtlKZmDUQzltuWACq4a/6Dr9qYJ+wJFEXsqm54bdd3aj
	 ZoNiox3QBU7B0DkBIFMEhdgzki7+B3O48niMdCp1ViumASXd3Ocb1Dz9KRZFPHpOqqjlU
	 aEH/Bs90acCdHozlSPPVsyPSE2zbecDMfbHa/3DqKhget6r+c9FdTdZifXu8L4YvI+Mea
	 kFWJ+FZuLEcTaIc2koGl6R1OvvG9Hstbl8Dvc/2NMePAEhDyavKT1eQlqqFhbUpwQWg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 252E31F00AF4;
	Fri, 25 Dec 2026 04:22:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798172533;
	bh=6L/Ivd+QN6ABn7lrlsLPmvCgk6agsMPaEf6fv9dPrZU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SdojA65ouRqs/QoBpvQ5N6gr0xv9jPIhXmCVolZdVDKwdqkyL95G0GKEtEdQsu99h
	 EgxNbl4AzB5/5R0PO82P4VIwXtfPYVkyo/uTg5rOm42xMNNgEfPMj11fG/bMaOOPp/
	 XNyKSDwIBV6XO6aDy3NxmQ0AWleczjTN6D0dRaDfuSVoZ3nvbjJanHjdISBMXAF/F1
	 Ko8If/IAissxwWuszhaw1LX2kWGtYpSnVVMofPDgKypNP8zaHJ3eEP8eWUOLgx/kS2
	 iGfi8vDTO/P7XUxrvtkw6xfsIMa3C4HebKcWb4LwUcHi2ep1+X8IOffbu8q55wy5y+
	 ehMfw6yF/K4AA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5D9F557818;
	Fri, 25 Dec 2026 04:22:06 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Fri, 25 Dec 2026 06:21:51 +0200
Subject: [PATCH v3 14/16] drm/panel: read the panel orientation in the core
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
Message-Id: <20261225-drm-panel-orientation-v3-14-48775405e7c5@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3429;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=H0lXReqwblDIEbuNTq5WfWXTmnQkhOtQf8s4D/S2hio=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLe9nlI/31bwJrwYoIV0DsGHJauKAdHSY3KUY9
 AMirX0LUWiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay3vZwAKCRCLPIo+Aiko
 1SyJB/48K61gxhtA6FPro6sVHf+m0muNZaae+C5TUgCWZoV6qZc1nlH+j7Uh8z3468Kwk+9PjJU
 3wFHPEr83+4kzhUcxCvPxO7usskd60uF72hm0jSkmKDSZ4Pp1GgPi+THJyitqNrDqFKmmXCQiRN
 g5/gsygBfH7CaOlU2Wh6qAgGffVku7tpMK/f+nXKtu9qwZ3HqvEcLIFT+Dc6wOVea7hSaXYpGYa
 7l64RFIuIOC7/JTK5WRNIGaepH9j/DYGLLNCqoG9l54UZ6AXow+lkhqJmaQJ4VBXC8K7BF6+RlL
 nKqA2PS80tVhJb5fHw3SJekAOEabWmZnYg+1nRhsPCIuUAOB
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Panel orientation describes how the panel is mounted and comes from the
common "rotation" DT property, yet each driver has to parse it and hand
it back through get_orientation(). 24 drivers carry an identical copy of
that code and the rest silently ignore the property.

Parse it once in devm_drm_panel_alloc(). The callback still takes
precedence until the drivers are converted. An invalid value fails the
allocation, just as it fails probe in those drivers today.

As a side effect all panels honour "rotation" now. Among the in-tree DTs
this only changes the Motorola Mapphone panel (panel-dsi-cm,
rotation = <90>).

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Tested-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/drm_connector.c |  5 ++++-
 drivers/gpu/drm/drm_panel.c     |  9 +++++++++
 include/drm/drm_panel.h         | 10 ++++++++++
 3 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connector.c
index 1af1fbb816b3..2e88b5677313 100644
--- a/drivers/gpu/drm/drm_connector.c
+++ b/drivers/gpu/drm/drm_connector.c
@@ -3281,7 +3281,8 @@ EXPORT_SYMBOL(drm_connector_set_panel_orientation_with_quirk);
  * @panel: panel that can provide orientation information.
  *
  * Drm drivers should call this function before drm_dev_register().
- * Orientation is obtained from panel's .get_orientation() callback.
+ * Orientation is obtained from panel's .get_orientation() callback, falling
+ * back to &drm_panel.orientation if the panel doesn't implement it.
  *
  * Returns:
  * Zero on success, negative errno on failure.
@@ -3294,6 +3295,8 @@ int drm_connector_set_orientation_from_panel(
 
 	if (panel && panel->funcs && panel->funcs->get_orientation)
 		orientation = panel->funcs->get_orientation(panel);
+	else if (panel)
+		orientation = panel->orientation;
 	else
 		orientation = DRM_MODE_PANEL_ORIENTATION_UNKNOWN;
 
diff --git a/drivers/gpu/drm/drm_panel.c b/drivers/gpu/drm/drm_panel.c
index dd18fba39f09..bf1426db56fe 100644
--- a/drivers/gpu/drm/drm_panel.c
+++ b/drivers/gpu/drm/drm_panel.c
@@ -890,6 +890,15 @@ void *__devm_drm_panel_alloc(struct device *dev, size_t size, size_t offset,
 
 	drm_panel_init(panel, dev, funcs, connector_type);
 
+	panel->orientation = DRM_MODE_PANEL_ORIENTATION_UNKNOWN;
+	if (dev->of_node) {
+		err = drm_of_get_panel_orientation(dev->of_node,
+						   &panel->orientation);
+		if (err)
+			return ERR_PTR(dev_err_probe(dev, err,
+						     "failed to get orientation\n"));
+	}
+
 	return container;
 }
 EXPORT_SYMBOL(__devm_drm_panel_alloc);
diff --git a/include/drm/drm_panel.h b/include/drm/drm_panel.h
index 989e7bcdd51e..8a72c5d5b5c6 100644
--- a/include/drm/drm_panel.h
+++ b/include/drm/drm_panel.h
@@ -236,6 +236,16 @@ struct drm_panel {
 	 */
 	struct drm_connector connector;
 
+	/**
+	 * @orientation:
+	 *
+	 * Orientation of the panel, used to set the panel orientation property
+	 * of the connector. It is read from the "rotation" property of the
+	 * panel's device tree node by devm_drm_panel_alloc(). Drivers can
+	 * override it before calling drm_panel_add().
+	 */
+	enum drm_panel_orientation orientation;
+
 	/**
 	 * @list:
 	 *

-- 
2.47.3


