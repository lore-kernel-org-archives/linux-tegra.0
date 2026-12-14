Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214659;
	b=C68DCy47Sr7VOaTgNKGRCZGPtpv3uceWTWDibaQH3UZDaUkjv7F7iaFTNN6Ch3AG2EE2
	 H1SSQwvkpkkYtmzf1D54SYlqvuiVacvYy4/iGtlnGRjqGN86LlzEjn3DHcirrVCL4aYR3
	 bpDHqZUiWSOK9pn1fGvHOO7KFOkSHkMXFbhbnqKx6WKTdx7yi3ICN6ssvS5Akanc4qMNv
	 3tfSMmZOgsb5QFMX+B2uuGtsgN5BQumpmItBfWWRfMUqxHRSq0Ej+UVct2LO8IE7rtJUE
	 lXtgdS0hnaPaSOesUQPP8eWT5g9v6io8xaFH2XsCxWmVqMCDgUdb/A/2N5Z58Tt63qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rIPt8Ty5otAYNJSdn8QSh/5AwTlwKIwvY4J1tfhw2Tc=;
	b=wT5btG9kg0dlQMPNQuLQp8TV0FCH5yRHeNDOOIX9imh6+bbk6/YWIvgUkQhqDgowyQ+S
	 25J5oo9NZrtwOURNQgxsOwvaf+3hGRNKJ2fQ+G1QDmi3kY61ZRqK4vZWdXzLmWQblDS7/
	 SbSutkJYxtDDYQJt+77D6Q540+GR9wLk6eLIw8719hxAtKkSvzIH+E4EDQUP4Lrlzb1Yb
	 u/E+cZVClyK8BGNwRZyKzQxyx3ThpEtHY62un26RJ1vWYkrOEsFJmNthXDNrd3kfCK1ML
	 S8zXudzLxq1J4EaEdxqpujo1VU5QD0cdpbGigZ9D9VsfFLpiros1FiWjYdieNOVn9sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kp542h30;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA458606A32F
	for <linux-tegra@vger.kernel.org>; Mon, 14 Dec 2026 02:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA458606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kp542h30
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-4b28d7c729fso1755741b6e.0
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 18:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214658; x=1797819458; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rIPt8Ty5otAYNJSdn8QSh/5AwTlwKIwvY4J1tfhw2Tc=;
        b=kp542h30MF88lrF7sUkyo+roLoVX4TZVSIKjqAGqAjTJM1cujnqEfDztli11g5bCug
         Aqrv5tkboBCCVkuABPpbG5rHt7hAbXLEG3VOu8ItMGtN1Z4X344YXzZb2aXgs3m//JE4
         PPoylZ/WcaqhzDZtmjpHzDord30PJhP8cOcmGg3+5dCPnxZsZLuqcQYKW4+v0w+jW4E6
         e40eyXy3QYVDKDa/LpugfdtFXPJUqQSfeDYMNhoc/OnsnXAnO7P4FrMZPhbL1zrnZI9y
         T1KmYj2PSOyLny9tpAriAh3Q0tw6SmVKVvgIoeJ9K+bu0umVBVHE0s3bmFXke8kmRJSR
         bfMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214658; x=1797819458;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rIPt8Ty5otAYNJSdn8QSh/5AwTlwKIwvY4J1tfhw2Tc=;
        b=t074joGvfckRWyDcr59h+s30sK6cxKaXjGEVwk+kvC6O3mrcKIQIGwhjavqaf6ZMGR
         Nv1HQr44RKrJXJP2+LX9HuZVnfWdB8Jq9KjfAOS34Ks/D27wFDWkkEbNYrI7Oqd5iTgm
         Gr7tqbLBvYyFO6Z/dp3QR94kQLCFxz6BfpoCJwOChfbeWZXr9oJGc3nk14+oVTw8601/
         /gzigNbORR2olfIx+y4hz/MfpS1ekfMrRynY4tYkrNpvqSXhcyauMit8dxg+kbRn6saT
         hB9VbqHcLWLEwhIoMvgo+OxESjDkJ98z5unDPvUSbWmrUjmAc8H403u62PcoKydO6wOA
         KStQ==
X-Forwarded-Encrypted: i=1; AL+hErGl4U0Js+0s5uDF3S9FdtddqgFJ1GHDVtoulcc4a6mTBBAEbpf9kKxEQa3trUEWjMGsWPnzBxLRPyW4Tg==@vger.kernel.org
X-Gm-Message-State: APuU4Z94wwWdDCkh6QrmFaEYV51sL1TfNlHwIvBcB7eq6eKo+RzerHpC
	91ibLjTIg5HuVCM0vGDgRVxZRFqkt/VeHm7b2G0oj3zv7oCw7p3VU2n8
X-Gm-Gg: AZFdTZe0m6Z5swscdc3cWrk/GO1DrB0vwAa7mIT0ieoob+AdXN41A/vE4mpbKWRvnwP
	4LB4jPCx4HQNUaGsagJEGzS2wEsyaOsz9p8xluzCGk1YMzfI/xJIXU9mm4VKhowhssIRgo8mpGm
	Rxhd9k5IuhRfjbr0b5rV2DJPLVgg9PKScqhmUoR9luVxG9EExR8K/jcALGUj8+Ke25rOqsqF+nM
	0F27mKe3fhev1PHaZkAg1RWu1MnULm0R2cP8RRnT16D9ZvbR2+vTczKWxXdRk+hC+/Cgi1WMWQX
	v0yDtQza3R3lXK2h8iubNCPT/DfIhGljb2rnFJJO1ftbPJ+kzqwGf78m0JsuNKaSJn7AHnwLrRQ
	7T8yz4YBRxYfrAblLGE2abOQCHh7XV3DJDJJq0xRjTkp2/F9eg/pY/7+33e5vH7YvVK6xLFcihK
	2lffD3anGq3fnbGzzdlKF0vQjETSQ+6Q5NF/SJgJSluvAyU221xp+4I9ObPhC5JO8Ok9gH4vWTc
	wzsLaQbZLZKL0H4QapqJnm+ujRmH0gpuYJr9Wg0JL1LHm6+P7MAJxte+Z1VAXZeL9FFaI1R+6Cw
	/kiuX8VlTGAM9xo8uUDKVOgf6Yx/KK71Vbq5B2kgoXlfekIS+PewBrvTFMA6T0JXpUeJBdIpvxk
	18/7TOuxRovb1XROJXEIvMk534fbGrk9ItJS3WYSuSmaycodyqnFihpbxDLtfunS+gZK/aU5wy/
	k8CqER7Ti1Zr5RBxyJziP18g9DmVlo/Yis9A09RWc9LTqnGnAUvbpEbsdZ+JxuehiQubu3G1few
	hI=
X-Received: by 2002:a05:6808:c2fa:b0:578:f283:2471 with SMTP id 5614622812f47-57fedc59be5mr5864441b6e.46.1797214657730;
        Sun, 13 Dec 2026 18:17:37 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:07 -0700
Subject: [PATCH v3 08/19] clk: tegra: Restore the power domain only after a
 prepared increase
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-8-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Prashant Gaikwad <pgaikwad@nvidia.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Ulf Hansson <ulfh@kernel.org>, 
 Dmitry Osipenko <digetx@gmail.com>, linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

If PRE was skipped or failed to raise the performance state, ABORT can
still change it. In particular a nested abort can lower the state
reserved for an outstanding rate increase.

Reserve the change in PRE and remember whether the power domain was
raised. Only restore it for the matching abort. Continue to handle
a provider-reported decrease unless an enclosing change owns the state.

Fixes: b1bc04a2ac5b ("clk: tegra: Support runtime PM and power domain")
Cc: Prashant Gaikwad <pgaikwad@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Ulf Hansson <ulfh@kernel.org>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/tegra/clk-device.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/tegra/clk-device.c b/drivers/clk/tegra/clk-device.c
index cef0361aaedd..43bfad350306 100644
--- a/drivers/clk/tegra/clk-device.c
+++ b/drivers/clk/tegra/clk-device.c
@@ -21,6 +21,8 @@
 
 struct tegra_clk_device {
 	struct notifier_block clk_nb;
+	struct clk_notifier_guard clk_guard;
+	bool raised_pstate;
 	struct device *dev;
 	struct clk_hw *hw;
 	struct mutex lock;
@@ -70,15 +72,27 @@ static int tegra_clock_change_notify(struct notifier_block *nb,
 	mutex_lock(&clk_dev->lock);
 	switch (msg) {
 	case PRE_RATE_CHANGE:
-		if (cnd->new_rate > cnd->old_rate)
+		if (!clk_notifier_prepare(&clk_dev->clk_guard, cnd)) {
+			err = -EBUSY;
+			break;
+		}
+		clk_dev->raised_pstate = cnd->new_rate > cnd->old_rate;
+		if (clk_dev->raised_pstate) {
 			err = tegra_clock_set_pd_state(clk_dev, cnd->new_rate);
+			if (err)
+				clk_notifier_complete(&clk_dev->clk_guard, cnd);
+		}
 		break;
 
 	case ABORT_RATE_CHANGE:
-		err = tegra_clock_set_pd_state(clk_dev, cnd->old_rate);
+		if (clk_notifier_complete(&clk_dev->clk_guard, cnd) && clk_dev->raised_pstate)
+			err = tegra_clock_set_pd_state(clk_dev, cnd->old_rate);
 		break;
 
 	case POST_RATE_CHANGE:
+		clk_notifier_complete(&clk_dev->clk_guard, cnd);
+		if (clk_notifier_is_prepared(&clk_dev->clk_guard, cnd))
+			break;
 		if (cnd->new_rate < cnd->old_rate)
 			err = tegra_clock_set_pd_state(clk_dev, cnd->new_rate);
 		break;

-- 
2.53.0

