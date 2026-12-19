Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797671966;
	b=Z0SibSQlZr7OUJA5Z6BiROtE8kmdLrQECXtnPlSdMlJhpz7WHdzU78eEXc/OhB0j9cZ/
	 zhqbWD7yBq40DYGz9iwDka9yCQPBJMbgtkrCyrSCnZkostRRNWEcz/qCKsZmSW+PFq32D
	 UgZWlwlWYZEF4uCNCpmR/tuXrQXMHuz4Dd0mhPDtBmVnBb57wdpMwfFSySarSOMMMGsoI
	 iZvzu1l0z0LwItRt9AV2piAhPjrfeoAvsrr3/FRQg36ikaiYW9ZQ55x9HO/19VnFk/ZDy
	 I85O8w4Q6Ox+J8NQst9yCRvF1Y5RpniDKCi14KlhOwNzN2Y7ndLswTHm46ExlanV8Kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671966;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=STsJoi0TM8benGEM6m/K0d2V7KqfFYImDZ+sl3YlHHg=;
	b=iEXvihdFLGLxV17Lpa4mb9ynLg22I3lkITO15gxPZwHVQs7pAX3ZWLbCJ3s6YTf1BAaJ
	 XfGFmO58jzxmKrVJxsNiAf3g6NFGze1Hy4Rpo0YfvgN5T8mWtgsCYXdAGQvmqLYgVd14T
	 SeJczpESS5q+RI3Br3jPR3dLVWdp19EfMHqITXr06U6FyypzEFyLrW39OjQ0l4RzpvpDv
	 CLqJ6dPbKTmoRK3a6xXAnHLQvavhe9PjKWOuQIGv6pp+UNjn0Q594D7n/wiWPIU9W9SBi
	 Ho2SeVtai4PVE6GVqs8c7N2g8kbVDjVsANLX+Y9OxW28mUSunoXsFOyXbow3OlmC2mQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kL3ceLfM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5656606A32F
	for <linux-tegra@vger.kernel.org>; Sat, 19 Dec 2026 09:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kL3ceLfM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797671966;
	b=YKpmavLJsJToi0CyxCMg6ZTp/FSGDpXpi1FYObXOx0tNbyOM0heJWLOtZ+kfshFR7uzX
	 V1zWlvmmDYSMXcaObnysI+iNu77PsrPgmGgDiy0LIfZDwZAR4sw9sGpXu5ZbWedlf8RDY
	 eeszg6BgZHt1ektbElns/UBYexH1UpUmkpp7cefz1a49zOLz5pyaRmEQkz6xJvva11Rnt
	 QOV9bOt/dk46lJz59rUreOXrcCaRZzT84JCVewvwXG+fZvb4aStLj0nvOcIKS26lHcm1K
	 peEaaEMp399o6GqKBK18dHd2BhT9ZkQReCsxcL9BCb9+Mkw5MThfEiIHA1jJH3dWPuQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797671966;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=STsJoi0TM8benGEM6m/K0d2V7KqfFYImDZ+sl3YlHHg=;
	b=CWWCC3ac6rDkK17t6EAPuyi9DOpsUaztcVWAOP2S1zIl9s9YWkxIr5BSRh5mK3QSlei8
	 28K3JpGOqTzBBc3Xfmvra35WyXeXB89yXooXvhD+oxAxhO024ag14RJOU/pMq1IxoffTx
	 QBKyC9DSLhHmaXIUJ6Feh1DAynwMTUvWW51cdLE8FWZLXyTJYG3w/zLikHAK5HbE1z9nL
	 7u5zKvINhekUx2fiKSbVqz3xK/HftHRGTotfY0IzOvaoRHYXdgSzryEg1doQEl+3sBZ8U
	 fqEE/IK2bbSlhY83lfvsnCc7Tik93HSJJqHJCFxyZ2TfBT5JzueEDloal4AywbdHYmw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CB05C1F000D9;
	Sat, 19 Dec 2026 09:19:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797671966;
	bh=STsJoi0TM8benGEM6m/K0d2V7KqfFYImDZ+sl3YlHHg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=kL3ceLfMdhvEgW0g+Zeel3rnSH4Yy76WcdwhvlFF2zkn7Y+i+1q/Da5EMXUrIrRp0
	 ryTMc2MlUh5vBqCde+V+s9KDTxwUcwpXOX2abTU0Me2FA66U/+E8O1xSmTUF8QZTCt
	 nF/NjCSZYrGFdcw1EugsFj8LJv5ThQwdymP+gfD6jpWJdchIphjhgDefqrJwE3V/0j
	 5hblDI3hS+Y8nvm0wKmLCI+XF17R6OLJ7CACWIM4s909u9cUIFFnrWv/ju9Rhgc7Mc
	 sZWrLULSO9TTmOLFhm3za1geSxTNZhl1SeOJTgmPQkQbGzYN2u5yZyWoV0LVJblVKz
	 TTvTi30yfOgGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C605557A1;
	Sat, 19 Dec 2026 09:19:25 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 16:19:24 +0700
Subject: [PATCH] drm/tegra: Initialize the polling helper after the outputs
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
Message-Id: <20261219-tegra-drm-hpd-poll-order-v1-1-2bfb19a8fcf9@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMwQqDMAwA0F8pORtYexDtr4wdTBM14mxJdQzEf
 x/bju/yTqhiKhWiO8HkpVXzBtH5xkGah20SVIboINxC64PvcZfJBmR74lwYS15XzMZiSNR2RD5
 1PAo0DorJqO9ffX/8XQ9aJO3fD67rA+waoPR8AAAA
X-Change-ID: 20261219-tegra-drm-hpd-poll-order-bb68bb1c8dfe
To: Thierry Reding <thierry.reding@kernel.org>, 
 Mikko Perttunen <mperttunen@nvidia.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797671964; l=2499;
 i=azkali.limited@gmail.com; s=20261218; h=from:subject:message-id;
 bh=XLcib+vzv1a/McD4wLa7BGOu0i45KgnoP4T2Csa4AbY=;
 b=bOS9LWnBAZ82LN5NBozlmZeIxI00s7p7YowNqba0m2himtcY3QHwwwvFBEeGcIh/dr00ZHSsm
 UiCAnSSsKDoCDw+Xc2d6Bh0nOB1dxT605ti5yVVtuSTeLzhIVm89ai7
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=76CMjtryjo7+vXWLhDyPiyjTZndpMKhUlX2ATuW10t4=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20261218 with
 auth_id=1925
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com
Content-Transfer-Encoding: 7bit

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

drm_kms_helper_poll_init() enables hotplug detection on the connectors
it finds, but the outputs only register theirs in host1x_device_init(),
which runs after it. Since commit 8e9c475060bf ("drm/bridge:
display-connector: don't autoenable HPD IRQ") the HPD interrupt is
requested disabled, so it is never enabled and a cable is never
detected.

The order dates from commit a7303f773571 ("drm/tegra: Do not use
->load() and ->unload() callbacks"). Initialize the polling helper once
the outputs are there, and stop it before they go away on the error
path.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
Tested on the NVIDIA SHIELD Portable (Tegra114) on top of v7.4-rc7: the
HPD interrupt now fires on plug and unplug and the HDMI connector status
follows without a forced detect. On linux-next it is build tested only.

I wrote the change. The Claude AI assistant tracked the cause down to the
init order, drafted this commit message and ran the builds and the tests
on the device.
---
 drivers/gpu/drm/tegra/drm.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/tegra/drm.c b/drivers/gpu/drm/tegra/drm.c
index 9fdb9e70eb0a..edb4197804e9 100644
--- a/drivers/gpu/drm/tegra/drm.c
+++ b/drivers/gpu/drm/tegra/drm.c
@@ -1184,12 +1184,12 @@ static int host1x_drm_probe(struct host1x_device *dev)
 	drm->mode_config.funcs = &tegra_drm_mode_config_funcs;
 	drm->mode_config.helper_private = &tegra_drm_mode_config_helpers;
 
-	drm_kms_helper_poll_init(drm);
-
 	err = host1x_device_init(dev);
 	if (err < 0)
 		goto poll;
 
+	drm_kms_helper_poll_init(drm);
+
 	/*
 	 * Now that all display controller have been initialized, the maximum
 	 * supported resolution is known and the bitmask for horizontal and
@@ -1282,6 +1282,8 @@ static int host1x_drm_probe(struct host1x_device *dev)
 	if (tegra->hub)
 		tegra_display_hub_cleanup(tegra->hub);
 device:
+	drm_kms_helper_poll_fini(drm);
+
 	if (tegra->domain) {
 		mutex_destroy(&tegra->mm_lock);
 		drm_mm_takedown(&tegra->mm);
@@ -1291,7 +1293,6 @@ static int host1x_drm_probe(struct host1x_device *dev)
 
 	host1x_device_exit(dev);
 poll:
-	drm_kms_helper_poll_fini(drm);
 	drm_mode_config_cleanup(drm);
 domain:
 	if (tegra->domain)

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261219-tegra-drm-hpd-poll-order-bb68bb1c8dfe

Best regards,
--  
Alexandre Hamamdjian <azkali.limited@gmail.com>


