Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506106;
	b=bX8q9/gvU8lCftjyOYizQPcBAugonUhxvEZbToB9bXWgNZpKt2N6pXSkVqq62LbI9uu1
	 VdwD4HXbbIHPTiHHTEmYdmuU6Z9mIMlPHf4YU0dPsgSO4ucj6+FXly68mFXrQBh4HfXSS
	 pOUfGivAKTuhzxwJmjnLiAHNP9HDxpU8T8nu+O/V4xnziiX9EbRBF85uWr8qAI9IA17+L
	 Ocwe64/acebCToB6wym7Gs3shPqxk00jOYRIolA9r91Zi8CPZrpAVuBPjulIH0nRZsFxU
	 ohMLQ3GHOWbyt0CwavS8ndhts6v6DE2NYaDFry7WY4/EZ7IzhUT/gv7jpRiDUe0+5bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=tBI2XQ2ZnxBM9tGiiE9Oi0i2vrepDyX+moy4vg4UH3k=;
	b=ez8J9RBxY/47Xty3PxULeD+q7RzNPBj/UI/tLXloULHTNxfhVW1BnhH6lh677XKfIlg8
	 KCQ6AClIwu7vnXBSR5CRrRqkXJwljRlpeQ0I+D2GS+At2Fyy7P5tTpmlpCnzr5yAmkGWw
	 /6YX2y/wHwgDkKmy5JnNUtTetBZWt9/4mdZitAgLFHnsgki56H8OKuGFRsBcVcfWFmBGJ
	 GGpZq+qvTyThHpB4vGJxvST1dJIlPt4UGudQ5A52SwqRZsoh6cn5av+spOn7FXZ2Dso4R
	 l1CZbaVB+QS5P4YnBtn732nPRlXsRzA91JlkXOHBY7hqYmw1Kc9VzdXmOjZBhx0zNdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YBF627k9;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B17BB606A69A
	for <linux-tegra@vger.kernel.org>; Tue, 29 Dec 2026 01:01:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B17BB606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YBF627k9
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-6df5e315bd1so6961636eaf.2
        for <linux-tegra@vger.kernel.org>; Mon, 28 Dec 2026 17:01:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506105; x=1799110905; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tBI2XQ2ZnxBM9tGiiE9Oi0i2vrepDyX+moy4vg4UH3k=;
        b=YBF627k9YLVwA9HjALebZkUS6sqbbDE+BUMZ6qhQUt4D0wwJenS+oa8Zs6ZnIS3Jl2
         kekHZu1eE3BJdFHjYaH3yQt6QbvCHBjNb7i34BgErk38mvWrwijnVD3R8wnRWaJ/sd/q
         vc6QeJwu177DelGg7drQjaCYHtmf1wCth5CvD5fAda7gqBOwLJtQnI9NBB7FwK3y5DFk
         R8apThJD769SI7J4PZloX8TG317qKMKpEjue08p4aZzf3ABYNshNtdc1Sq9GRqPoDhHH
         Yp+K6vLoirI8GI6VjwQhoAPrUfLAbIKXqjE86SqYIjDKcx1pO/vRcfQdjBXWscurVo3u
         lEcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506105; x=1799110905;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tBI2XQ2ZnxBM9tGiiE9Oi0i2vrepDyX+moy4vg4UH3k=;
        b=0iQO3tmsGrgHFZblQ/JwI954Tmxu70UdIZ5aO/ZvnJNC4La2XVNo6w84TRv+8xNhDU
         CFfS1a+psTnnhrzTk0A1tpcO1pHa22+QtRD/lon/pAgXVGCNPPXVfK+XqnJawhWO9m/d
         Mfw8z9dBh8+w0LxFyRINB94h4KA9+Yxu3Xqv8+t6AAHPTIhPEukTI74o/oLeBeBeOu/v
         773RSVDs9cxb61tppmCb9oOAaTBZWh4/BnFU8+Um5sYYLnJTopsDwpj724KVQ9TouEiN
         PFR9a7nzNUqNUzovmkP2JgprEsLC2fTrkHGzUtEi0zQFN6T8ORgouQuLwYSMf9VQSS9g
         Ubpg==
X-Forwarded-Encrypted: i=1; AL+hErE4yqBvYJVX15FX3JgO16SRiQcSDOjZjqQsMqiNM4vwbtJECQrni7aut9Py4Z4GTzi9lJ6tiffnTtr2DQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHMyt7lV37zJt8W2VGg7BXH8TO6xbcHt6piHOWHyYcEhI2xGBVp
	Bm4ukXeMWAxIdHIIDYyf/h/cJlNZy04hmGQ9iMPNucNr+nY40mGBuS9n
X-Gm-Gg: AZFdTZeNVhKbOcDQi+bSeXszipq3hbtA+9q6MkY+Ee3Y2rlteuaKJSeOJFtmBDGnaJy
	MTLArWFRDuNrwFNg/7YRlcs1cYftLMRm0VSW/BXh4XWK4PkP8KtBPZVjBXnAAW4kz8WoZQxSZLv
	8Ul0NtPqZA4WimNGP3i5rCMBDsGnGMXu6iW+MRoKZQdLUOwPcEv2ndgUc1len+X/aLlsNHqBIdi
	r34bpvYN9TTjDmT5qbDLnjf+is0/M4657+n7lLXXRgTOCoYhInYptid9PA153EKfYJvKLgp5oxY
	UgOIT6VcWY1zmFFpeomL4IVvnOt2EDSaKC0uMlH9vBpHnRKmlo8ntKE8sO+6L4kp0T31F0+MPe3
	hIDTuT/ajxia6ToogZ4WBNZ46EGa7rWGWNumwLC8E8F01A8n2c2Br1kO99SYTTIC02sSxjOgjAP
	wAI+h9o3VCxMSv1jMbSG428MYFe+60CguqDpKVY/4EL5CSkrxjGbzkAjDRpgtbjQTc8J5EfFh+d
	fEeb1sl1vdi2wX3dAUJ5kf9ejREeTnj//FZbzms2I449fZ3lz899n/aDqgSva8YPefhOI11YRSS
	/bTP3+rWegl8sfAvr3Z0zJijVRjCaG80P2UtHnwtO1GDxorhD/EwG2F6TE8inMIp9tE6TYGFkjA
	YBLfLktBRc7SpblvVP6oJhwFeaQ002Uem7T1yUYpNd8f1On3mPhgSuW6RtSn343nw68wB3Gpk/X
	HRFytJc0oFw8faBZkehRpzwehbjoJGv+2hFCweQadjZ2V6RpbKbrzWZM/eTo7/x9wo97hSTMqIj
	fFIrXH7YRPiYxN4SQF5gPZwIw==
X-Received: by 2002:a05:6820:198b:b0:72a:6c2f:e525 with SMTP id 006d021491bc7-73ac8a166eemr15761965eaf.80.1798506104706;
        Mon, 28 Dec 2026 17:01:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:15 -0700
Subject: [PATCH v6 08/25] clk: tegra: Restore the power domain only after a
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-8-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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

