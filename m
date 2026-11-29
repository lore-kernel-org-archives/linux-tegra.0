Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795937445;
	b=bqFdNv0JmPrwj4e37MDhoUIsOrbkBmgXzbeWspxRug0v6sWZNURXRZCkScivTsqJVdnE
	 QO93X+Qx334tuvDsQ3+uV1pvl/igpVnOIVMs4q11DfjKpEKekhu6kD+KL5LVCQg8tOOxO
	 lcuBwEeWyTvO2fv2N06MiRNDCoSXEu1bkUVIZ129f/5lKwT2+kgG/5sv2rLvN26y2FM9q
	 xntbeRu1fSXuCyWQ3Ft4a7hdp4dGvT/sBe8cerJ2RqHnnMlQZym0lQrLEiH1pbKiBSXJk
	 pM77n7rbqlWgY7D0DA+u9U/Tpsax4sohOYeFNSs2JyTeiBvdlHjtV4g6PXIa9zVuD2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937445;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uuUi70dSm+Ykbd5aGlcQypZvpcb8zi6qAYrKbu8CPVo=;
	b=IzN3uu2ejUKJICWr8ILzR+vb2hHkksekC8DD2bo4rjLiApgsYSqbjpqMbLoOtBTs3w8K
	 lPlI6NGVn+7w9IXqk4hUGQKVjqEmX/SIUCvCrV1aLwyFoh7xwONNOnOZy8qGqREYuarUS
	 SEeSujMyHhJkGNqDI0dgGoIbWaakZ5gAJPLCXslTspQhUufJr7JATW2pgvyHAIFaH4GSl
	 UUl0ssWbdvVpsvoTI7CCKXOpYS1GiBYpGaImHSMQ4TVGSgqv455a8pSB91XZi5xLIp6vj
	 IzDW2sinhwUUEW5EfpkoDEFCnCx2uiD56iU9APdeVdVxjyWPQFzFIbkH7FVqho4CWQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSU73fuy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02711606A31C;
	Sun, 29 Nov 2026 07:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSU73fuy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937444;
	b=ihLj41T9KxGSoQf/vH4mLcl7yCcXw1p8UzBxarZRdb1XRc8PH6MeUUHjkTlyQoamKwQo
	 gV5AiZZVCBSM8eGTqTJeOVfuIq71F1xZY5eF73k7TOM3M3hoLBRo4VRucNTeft4dT8/qU
	 t1/4Kd9Ld2f9rpudJiA7fA30c25+rZIP3QNS9UONdyqiGoVjeGs7OIJFpAnmhbQ156NdG
	 xOB6iUgnrn4nWel9ND9D/vwoFuavpUrBkqTE7VjyV+LXu6/oRXHegXmGlMCF8yBdBJqE6
	 pb0X/SK8IXZ08XQV4ZXXvWRypO6ug4sfgYvLAFYDU5zGeXRMNFpRCcaLs4i2fuEpIng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937444;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uuUi70dSm+Ykbd5aGlcQypZvpcb8zi6qAYrKbu8CPVo=;
	b=Sm+7KlbVcoxV93g1aoL5/DlDbvYMc1GJNQTMXiIw5YWo8dwiNXvLvcy5oXMRsWdTpbcj
	 kPlXgl2zm7lOtAERGSsBMrxUPhEo/nOZYf9MJvJIMtOnRnSX21iAOdMBWKsQCMnFwyzAv
	 pQIVzBMP+qnYzLqqFiw3HjIWTQio6vnYud+Dd+NoWk7+MR9lWxssmexd4oy9K3FTC+cdU
	 32jjkbFJYTmpV6CI3Q5hJL356UyTSvvmrx68NnUjc0eub9Z+UrwptLyxFdDZZxKvoO78K
	 pFqj9PNgLQ4HcRT9Yn3fimQZTT7bCcL6p25mCc6dXg8odZwdGTM+N+yihb6FxbDvogA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5EB1C1F00897;
	Sun, 29 Nov 2026 07:30:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937444;
	bh=uuUi70dSm+Ykbd5aGlcQypZvpcb8zi6qAYrKbu8CPVo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=bSU73fuy1IMNBqKg3lAKew9OB84URSR2j4G1oCXMMtqBfS3Pf/0+9IuJiR6h6hiTG
	 P7xcGhG3m9EEg19TMkdwmcu83CD1PkiH6+6Yv4eBhGTv3RBrbwzOHJtR54MBoDeqaA
	 StcbBXDPsggIQFxbj9fVJBcS1baG/5W4HQDsQBIK77AeU2H/uN1vzdmT04/r/4xA5Y
	 54Qaikf7L/k/erLNDsBxJukdW88SsgxSWhqZ8FhFDLEhfXl9Tt4uypfx5oBgE//vUs
	 FN3x3AWg4LyXWfy2zfRIHR1KKuH8aEUmdKgopDVIrS98PXArnkvXjYqvMPGrceOImZ
	 jKq8OqeanSqKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DF2674E390;
	Sun, 29 Nov 2026 07:30:40 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:30:38 +0400
Subject: [PATCH] media: cec: tegra: Disable the clock after unregistering
 the adapter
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
Message-Id: <20261129-s2p-d85-v1-1-a47d1802b2d7@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDXRygiuIhbKlLFAOoikcXfF8
 kv+9wIIeSaBOgng6WThdYnQaQL91C0jKR6iwWSm0NpUSsymhhJVQQ4xtxrREsR68+T4+p6a9rc
 cdqZ+f+dw3w9D3E1dawAAAA==
X-Change-ID: 20261129-s2p-d85-6ef553b155be
To: Hans Verkuil <hverkuil@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: Thierry Reding <treding@nvidia.com>, linux-tegra@vger.kernel.org, 
 linux-media@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937440; l=1505;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=BQV0KxIhb2eVSSOx6I7NPGeEUUBbsaBBRx4kY+UUC1Y=;
 b=kS4Xo1gFud9OqnlL4YXtMxFn0LwaEAU97QUlbUsRtBZAGJk3Aa3LIggHfNVVaw4SwK+zvQW/6
 JwguaViP3LCBxAPr8LnKPhWzXF9JehGtudqxr1vKEArZAaRvzjLHlo/
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

tegra_cec_remove() disables the CEC clock before it unregisters the
adapter. If the adapter is enabled, cec_unregister_adapter() calls
tegra_cec_adap_enable(false), which writes the CEC registers with the
module clock already off.

Unregister the notifier and the adapter first and disable the clock
last.

Fixes: 9d2d60687c9a ("media: tegra-cec: add Tegra HDMI CEC driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/media/cec/platform/tegra/tegra_cec.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/cec/platform/tegra/tegra_cec.c b/drivers/media/cec/platform/tegra/tegra_cec.c
index cd0f38c88cb4..bd0342673997 100644
--- a/drivers/media/cec/platform/tegra/tegra_cec.c
+++ b/drivers/media/cec/platform/tegra/tegra_cec.c
@@ -452,10 +452,10 @@ static void tegra_cec_remove(struct platform_device *pdev)
 {
 	struct tegra_cec *cec = platform_get_drvdata(pdev);
 
-	clk_disable_unprepare(cec->clk);
-
 	cec_notifier_cec_adap_unregister(cec->notifier, cec->adap);
 	cec_unregister_adapter(cec->adap);
+
+	clk_disable_unprepare(cec->clk);
 }
 
 #ifdef CONFIG_PM

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-d85-6ef553b155be

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


