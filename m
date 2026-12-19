Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720113;
	b=YE8gvJ603wats/ESrBHfJ9TPiD8nkF0tqKK9KewU1urJzhefTK8AImpCDogxyz4cPaab
	 E9/XD3uCIbT646kT6/UG7+CSzf3MqRt1AZCWnhzWy+0NzVWtBt2+HpEIiSXbRXi/qrRG8
	 YyGQG9maxvXfSsNaIgETMw4PQ6chnzzDuRLv1hfLK40Rik26y5MUh/gd8Dp9hCOfz4ecK
	 Gg2tlA2tsa+fjH6Qjhfg/O3lGr9gQdx55Cffe7AiKCpQwwCIRCS0qRNJCO5aKRjst4jxj
	 o5211LLUCkmGipQN/HQnI2VSkNP1wxXUpKIktx7swOHKEVFAb7sXu/hlJsGhis22J2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
	b=IrJWbWWdlG1E2ZfwWLz2ogGrYalTcfF6k9hkYfDJl8A4EsmvxvvoIpRjBkZ5dnuc6aFM
	 7WbiKyki/TQqnpcoOL0zWBBVKWY7FIFNGlJXWFG2Ev8ju06TYAS2hPaAg+MZsNZf4gGle
	 L9x8kl1OFu1DLBGF6iA6wZGOfTr3zAH3UHqUfOkpIN6Wxn1K9u4OmqQWTL2+zfBULYPpQ
	 4A3Ieh6r7zxxEreZngSWoBL2dc+9s64LeUaAqy3azKLO1HIZHcpLj622RFpExlSWkGRdo
	 EYWUWjfOoqCO17rqSE/3Rty6xtVsKZfaJCFPh+YFjZJWC8EyccZNLvOVTyPEuecTvVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQnehm5D;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F05606A692
	for <linux-tegra@vger.kernel.org>; Sat, 19 Dec 2026 22:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F05606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQnehm5D
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-50a68a295c2so2140976fac.1
        for <linux-tegra@vger.kernel.org>; Sat, 19 Dec 2026 14:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720111; x=1798324911; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
        b=KQnehm5DQTrTqdG/O6OS/9UML4O4Bg6vuRDzsXwUyjH3MjJdp1F8ZdR8tfh1+onyF+
         /sZcVKgAksuSBl6lFwgoWNVnnrGr0rg+QiU19Qphawnx3qpVH7cLYQ+WcTa3CT5RLARr
         tICo1Ko6vkC3UdvMwK4DcRbD0PpW+sL7fZHG32TYnyN1RZTP13FupfPGT4EQvs3FVQCd
         QDBIQ34r6b3y50CVa+dESGQINlarnPGgwR3tVB4ZrAfQmr7g3DHMxw75+ZrM6oonttZw
         655wxQdJRLoi+jIkFhH5ysbeO/+5dbc0j0jr7suGFIl/6qrMzC3av/LWgAzVFpq1G2QA
         zrTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720111; x=1798324911;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/U+GW7my3Foq1n0nBSf/Y+UQ5AgownhYA0fLOVIlN68=;
        b=eQE+XCOueDpC0s4YtE2GX/KzD8O+JAkGzGlQa31P42OizbUZwKJVypOdjVvzb0rTAd
         ar0UuPmlJX39lFEJHSaixuz9FOeXFqEAbN4I0K/LYvYqSuwKCTAo9BTlp5lGe3EL+EZT
         /46L2V2vEITcuf3eowOYXb4tsN/+ggPSXa1dvTwrztGLLarBhXBHtMbbklgyPcEzK93b
         M20Or2eN1jq49npO3ozktXyOvGMCnYutdi0nnHcEYCDLNANvK9Mg7OI8f+sMhuS9Dd5Q
         TDgi4gIiukPsPtfP33hb0DuDm8jvfj5UC3zkinMOH+g87EWe38EbS4mXg0yr+tYyTkXj
         1QTw==
X-Forwarded-Encrypted: i=1; AL+hErE67tVml0Vj8tJsfjfhfSgD8DPOrTKl1wptV+kLhf3nwo5lYyp1M2zf6YOdTfpIMUGK1dreUgM8JLV88A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHqTOCogcRjKxk1mbpIKy+hVrzuuoa8b2WLihO5LoCfM6hkUTMN
	4ZL+r9iJdb0WXoReqzx8hCqoG9kAQjZXSA6gXa5EcGACGmDChP90g30+
X-Gm-Gg: AZFdTZdVU1V29GfXeClKmBjMiYDQcK5IM39PbOkXi07VR7iFZDN8zpA+oSw6ujwXOEB
	bONLPZX7ssZ+uAMOI/B44uPpUsFG363WAj4pdspUKDTaJJESYDMbKnHyS5DhAu0ZJ89L3V+5KdE
	WM5bBVeN6xh3t1zCUfBTsr+4lwLK4wHjmAza6+c5/oAp6XhA+6kzCwouXbifJPrTdPuK4x9vxDR
	m9dU8UblpttMqXmFn0H0dV4jhE3Lps7hDOpXSF1i0RToC9ivGqaaRIWc351ovnB3RSAtCokbLlC
	coP/msn8tIVEqXbiFUW6HwWaQdryLKa0BEI1JPwfIczOw898Gf9d4R24wA7kel3rpUWcLlH7RK0
	G5xdZRwDiPpULehl5x5UIat0gynozkvwcUI1uChtxU/OQztL5qoF4bO9cerMKXizL9U9L1uD/UO
	YWeibKDRXoH4n+bSgmvAGhsTGc/SPQvDnlH5CU6KYL8ZiHjdilGcvQNZQ+AG6VZJ6Wd/6zUfwO/
	QerGtfdyXQ3xzfOa8ml6mupOSt19ZdRhoTvMccXYGjO9bfjAXKbtkxYeh1o9D6VpbZ7GuTPLCIq
	nMKLf+SthcuniRAqXsx1RAPZj+idP5W6Xg+vbsFAV8kWyaTvfL+Vk9bo7LXTq+jX6qRGeqmY0c4
	ZHLd8i+Sq4ZjHWyx5WXC+N6+5ZwTTNsfAAwpHfBp4cx01YaBgVKXP/GtS0lr2WdfRb3ZG/lVJcp
	Abyqqh36j2lUqhzPRhMYYb4MpNMk8lWd9h6lQXa4uAG9sNNmJSXy5UPy0nQ50+n8BZNQubVnuOL
	Udr
X-Received: by 2002:a05:6870:1d0b:b0:4dc:120c:c82e with SMTP id 586e51a60fabf-5121eb0e9bamr2296850fac.13.1797720111167;
        Sat, 19 Dec 2026 14:41:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:35 -0700
Subject: [PATCH v5 04/25] soc/tegra: pmc: unlock only for a prepared PCLK
 change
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-4-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Dmitry Osipenko <digetx@gmail.com>, 
 linux-tegra@vger.kernel.org
X-Mailer: b4 0.17-dev

If an earlier notifier vetoes a PCLK change, the PMC receives ABORT
without having taken powergates_lock. Unlocking it can release a mutex
owned by another task. A nested change must not release the lock held
for its caller either.

Reserve the change before locking and only unlock on its matching
completion. Keep the rate cache up to date under the same mutex when
the provider reports a reparent without a preceding PRE.

Fixes: e57a243f5d89 ("soc/tegra: pmc: Query PCLK clock rate at probe time")
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/soc/tegra/pmc.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/tegra/pmc.c b/drivers/soc/tegra/pmc.c
index 721e9596b07d..87f2ca6cb720 100644
--- a/drivers/soc/tegra/pmc.c
+++ b/drivers/soc/tegra/pmc.c
@@ -451,6 +451,7 @@ struct tegra_pmc_soc {
  * @domain: IRQ domain provided by the PMC
  * @irq: chip implementation for the IRQ domain
  * @clk_nb: pclk clock changes handler
+ * @clk_guard: identifies the clock change holding powergates_lock
  * @core_domain_state_synced: flag marking the core domain's state as synced
  * @wake_type_level_map: Bitmap indicating level type for non-dual edge wakes
  * @wake_type_dual_edge_map: Bitmap indicating if a wake is dual-edge or not
@@ -499,6 +500,7 @@ struct tegra_pmc {
 	struct irq_chip irq;
 
 	struct notifier_block clk_nb;
+	struct clk_notifier_guard clk_guard;
 
 	bool core_domain_state_synced;
 
@@ -2593,15 +2595,25 @@ static int tegra_pmc_clk_notify_cb(struct notifier_block *nb,
 
 	switch (action) {
 	case PRE_RATE_CHANGE:
+		if (!clk_notifier_prepare(&pmc->clk_guard, data))
+			return NOTIFY_BAD;
+
 		mutex_lock(&pmc->powergates_lock);
 		break;
 
 	case POST_RATE_CHANGE:
+		/* A provider can also report a reparent without a PRE. */
+		if (!clk_notifier_is_prepared(&pmc->clk_guard, data)) {
+			guard(mutex)(&pmc->powergates_lock);
+			pmc->rate = data->new_rate;
+			break;
+		}
 		pmc->rate = data->new_rate;
 		fallthrough;
 
 	case ABORT_RATE_CHANGE:
-		mutex_unlock(&pmc->powergates_lock);
+		if (clk_notifier_complete(&pmc->clk_guard, data))
+			mutex_unlock(&pmc->powergates_lock);
 		break;
 
 	default:

-- 
2.53.0

