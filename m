Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678454;
	b=LEsTIYbhHCND4csQnS0JwF0VPIwUv2/P3ksHzrY4PY2D1bAgPY+0R5DNX3glj6+vbc10
	 RPaT0y34Fcw/316QhibqxD5T8+LCIIUhLAjr431mp5n0NS2Vb4gtJCgaiI6/9jrfkLHZL
	 8WGkBG859yuW83tuPS2GGwobrT6WL9rGh/i1tqEfBHIVq1LrA32j3aWuXS5TTxFPXCfuR
	 ueD6YbAK0AmkDZiZ93Ly5xyWdTvdUPWQ3xqkwXdwubxRJNwXTu5UPonw08uvZnvVb/t4u
	 Yg/6FR5O+HfLVnDGqL82whplbiNPMPZWxOgRjVjP6rY0WdnsNp2PMeBm/K9cN0qylUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=tBI2XQ2ZnxBM9tGiiE9Oi0i2vrepDyX+moy4vg4UH3k=;
	b=MufuG6GBNgN84xTRFMmJeLs8OT07TqAPYHEIDmQIZOM61R8sFaexXu14GJNqdBYWZxYD
	 01FsHXgfT6vD6JdnRWbiGIAz2F4raz11PyO9x/CncCVIBRmSXWzz5cGJaAiTOdvZjHkWL
	 hycVvOslZeNxWlqtvmzarkf5gBdsEguPeaRM7iVxj2Iwbmvfs9HpDmWkJJoVZJM+1jFu1
	 enyqbD1JXCM/L34BdQM8yvlgIKhh3ZhnjBjZ8hlkl3lu1uqCA9SIV6sOj4eis//1Cm1xI
	 8nrJuv3OAZ7mvZ3ikfMFEtlArqn4A+qSKWRU35yZ4GsucNw98VRvX0E/AIGNsmgfo2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W2F6kuVU;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D656A606A695
	for <linux-tegra@vger.kernel.org>; Thu, 31 Dec 2026 00:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D656A606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W2F6kuVU
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-865d82bfaecso4778978a34.1
        for <linux-tegra@vger.kernel.org>; Wed, 30 Dec 2026 16:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678453; x=1799283253; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tBI2XQ2ZnxBM9tGiiE9Oi0i2vrepDyX+moy4vg4UH3k=;
        b=W2F6kuVUhTCk254vte3ugHgLqIxm5CHMqw/spbvVkh7pMp7mi9M1JwCf62bxm/zwXS
         gjaaEGp33VBGRi9pM+OOSx2dbD2UU2lV4ayMu+DsJRt/6sWVnE5NVGXa3QfejzN1z60L
         5WB8f7GCMcJECqPR44HTtXcuslLGCNrSgkX+F8BDpEKFap1SHmBavsiuMFmaCHAKIfhb
         e2yvA6mq08BTXAm6O8iDDUbebqFPLwse4YrMeq+enblWNLQ3DBNU4uhaUXidGmoeh6uw
         csjbkGbedpDZCAxI85OE5Rnhdm02/Udzo+p9EWjT/nhy7NikeDsVqegLsON3oVY/1Dg5
         VsTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678453; x=1799283253;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tBI2XQ2ZnxBM9tGiiE9Oi0i2vrepDyX+moy4vg4UH3k=;
        b=yTYlNTz9AXvQXYlxe7W6W1LdpTrd97Ika7gbpaEBPUOGlCjDFfhBhVzpGk6UpuYjqW
         U3a0FVSdFriVp2eMzMqUmWNWsPa0rqCHdVvzKtJ/ygeN99rXP/gD0YDk1irYsPE565es
         zckTOzE0F7reN4t5aj8wWbn/37tFXE89XC18DFL/wLv70o+HhzObuWUyv92EruABFRCY
         I4DLLaOycrcmNTJyjEBdSUDd74iMnGh1hrWmN+dsroDNimQuV2ow8bvqsYdrX7z/fY4v
         oPGbkLzElusDgcOGWmH8K9I25f8XKi9zlVwsjkjyA9GHFxtzt/EM7QmCqGFVID7I9GyY
         q2Cg==
X-Forwarded-Encrypted: i=1; AL+hErEImYqmkK+9o+q7i2CVOFEGUCa03VsEgnorFMI6AGPuo4JctmN4NO+/kD20NIy6/Wfq6pTeP08TYvhmKw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFErvTg2r3XCIgAtNFlGxisS/3ywVM4/d6BhYUdqiIH6NoUXvi9
	eksLBBzXhAWzHBd/Dvr9eJkv4f3mvOY76BzopW/RaaKQjx5+0gOXDykq
X-Gm-Gg: AZFdTZd2jFMe712ErugcJ3xqWxL8lqJ+p+jlqyTNPHYN1hzP1Y5B43ZlvtFfU7IJGa1
	1wV9Y5QIGQv7r67s37aA+Ug35rL1BQ4eWNtCEW+IKltpR4y8cQfTE6pAr6fqeOAqwUkpivg2DPx
	r6X6vYvJQCw5zJPx5ydjfItl1MItRUuIp2aAT3TX2rw+OcAuDryKY+8La9OZk6e1oPtpy0q1FSd
	rTpyq1dNyv81hR0/L1LKoq7FXZ7QzTzp4OQIdeoyqJvvr6FMRd1Fv+JB7gDWwjufDun20XtIWiS
	FmMM+Nknfmm1Ihlo2jmObwb4TrHToXSnPx29UL/tnSbs/+KVnev5WEd+Mm4aV/aLK8TbeEyo6I9
	WclYXHOJRcj8edeyHg2WRmwjUiNiAB2md1e5g3VntlZdyg4z3ytBJzlQQqXQriNYwfSX1E7EUUf
	ePJSRdjho7qdZJWDKU5/DAiYH0PWB4Ztqny/BLnw8CvtL0MKC/jyXFeS3mqpIeTWeQcJwY80x9m
	P+uRXbhdRZkEOjjM5bSiIO5se/QHFI2MCHqgz3eujgpSJIjyBF88gTwwrBKN7nYeSzQdaH3BD1v
	9SSMy2MKXU8uzY56F+FQo/CBk6F7FjyHhEZUTBz7DmSpjV5sHM9FXRz9o/owvTLhYKxdR+qSiOF
	Nj5/CsaU/xt8AKwvkqK6Pw3Clu2PREe32LLUmUwmaIP8PA5VIPWWx9dEVPNNeeZpBkifn/U9O13
	aJ5htBl2yb2iHHTcw/W+LFMbohT4HXaEyrHbYx6wYFsLNUThn/STfAvIl6ScIwNs7EklTR4Xw7a
	IM=
X-Received: by 2002:a05:6808:1486:b0:573:52b1:bb00 with SMTP id 5614622812f47-5899e5aed63mr24266202b6e.39.1798678452677;
        Wed, 30 Dec 2026 16:54:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:35 -0700
Subject: [PATCH v7 08/25] clk: tegra: Restore the power domain only after a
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-8-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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

Reserve the change in PRE and track the rate covered by the power
domain. Undo an increase only for the matching abort. If another
notifier compensates for a faster parent, POST can report the old
rate. Update the vote whenever the actual rate differs from the one
covered by PRE, even if the clock did not slow down.

Continue to handle a provider-reported decrease without PRE unless
an enclosing change owns the state.

Fixes: b1bc04a2ac5b ("clk: tegra: Support runtime PM and power domain")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Prashant Gaikwad <pgaikwad@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Ulf Hansson <ulfh@kernel.org>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
---
 drivers/clk/tegra/clk-device.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/tegra/clk-device.c b/drivers/clk/tegra/clk-device.c
index cef0361aaedd..af218b54e0be 100644
--- a/drivers/clk/tegra/clk-device.c
+++ b/drivers/clk/tegra/clk-device.c
@@ -21,6 +21,8 @@
 
 struct tegra_clk_device {
 	struct notifier_block clk_nb;
+	struct clk_notifier_guard clk_guard;
+	unsigned long pstate_rate;
 	struct device *dev;
 	struct clk_hw *hw;
 	struct mutex lock;
@@ -70,17 +72,33 @@ static int tegra_clock_change_notify(struct notifier_block *nb,
 	mutex_lock(&clk_dev->lock);
 	switch (msg) {
 	case PRE_RATE_CHANGE:
-		if (cnd->new_rate > cnd->old_rate)
+		if (!clk_notifier_prepare(&clk_dev->clk_guard, cnd)) {
+			err = -EBUSY;
+			break;
+		}
+		clk_dev->pstate_rate = max(cnd->old_rate, cnd->new_rate);
+		if (cnd->new_rate > cnd->old_rate) {
 			err = tegra_clock_set_pd_state(clk_dev, cnd->new_rate);
+			if (err)
+				clk_notifier_complete(&clk_dev->clk_guard, cnd);
+		}
 		break;
 
 	case ABORT_RATE_CHANGE:
-		err = tegra_clock_set_pd_state(clk_dev, cnd->old_rate);
+		if (clk_notifier_complete(&clk_dev->clk_guard, cnd) &&
+		    clk_dev->pstate_rate > cnd->old_rate)
+			err = tegra_clock_set_pd_state(clk_dev, cnd->old_rate);
 		break;
 
 	case POST_RATE_CHANGE:
-		if (cnd->new_rate < cnd->old_rate)
-			err = tegra_clock_set_pd_state(clk_dev, cnd->new_rate);
+		if (clk_notifier_complete(&clk_dev->clk_guard, cnd)) {
+			if (cnd->new_rate == clk_dev->pstate_rate)
+				break;
+		} else if (clk_notifier_is_prepared(&clk_dev->clk_guard, cnd) ||
+			   cnd->new_rate >= cnd->old_rate) {
+			break;
+		}
+		err = tegra_clock_set_pd_state(clk_dev, cnd->new_rate);
 		break;
 
 	default:

-- 
2.53.0

