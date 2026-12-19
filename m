Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720117;
	b=XXFGF2jgKjKgu4+mUDiEWHbZZetWK35qVpM/hAJ91J3xpTg09zOfZPoMh79l8q5mzAoB
	 B3BMii9SxO2NtmR0D0G1uydZfMZ94sRvle5MpueW0MwC/jCfKYEmzr3Xd76hPjPsZV/uX
	 PXWRWiV56HR8aOuBtC35SR0ITzDN0DlVqYJ7FzBpuX7wFKWL+0BagUe3suS+YdLno7rBI
	 HxLkqDLyR6nE1carI20X8RtHXPmE4KHMn2VO61rxmKtUAJLPJbPasF6ZLkH7bxe6vXmWw
	 UgafRfM5f66XellhTAWzvQMk9dLudZYuQ3YU0/FX8AwlvW2JGJTanYbayKFlHDlUzYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=D1trnhOJhU1XQ+W4y0PVnpOjJMm7HYFUZg+nUExEhO0=;
	b=en20MhZc9CMaLrlXK88SKfraSXEKfILKyyBW+gtpmhNoKCoOfmC3IWtGiJ6/4/M/CBrL
	 lqP72Vz4MW/ZNe6WOU31rDcrTCfwMzGu/QmGF+jpV5T+lWgM6WRWx+Z8upKE/D/IoKnde
	 Z2OLXwe3so+FnststwCQkOB0DJFB3amnfb3+cmNcQjgR3FQ8BqK0EnE9FgKd//p2RHWMA
	 NyKlCBEMY6UMfVbj+Tq0T8CTGWG6hTWEK97HK1JvixH8y3vggO1wfFuurtVSubhgvuoiP
	 pheuBOElTo41xo0Oo9EKIphNfUjXYyxhw9hgkI35MKw6da+0sMxcMuwMIGNUBG1uFwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UU3bjOaD;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DF7606A686
	for <linux-tegra@vger.kernel.org>; Sat, 19 Dec 2026 22:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0DF7606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UU3bjOaD
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-510e2404096so835051fac.2
        for <linux-tegra@vger.kernel.org>; Sat, 19 Dec 2026 14:41:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720116; x=1798324916; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D1trnhOJhU1XQ+W4y0PVnpOjJMm7HYFUZg+nUExEhO0=;
        b=UU3bjOaDyYLuk1WgEjYHzqry9v3ayetAwPq7RRZI2nj9STx73l+Ci/2KbuvkRZTaOM
         j8Kl55Vp0ZvotL2I3y7zmNu3NMHCpIvGpO0snX/WidzAm5vXK3e6D9IP/fX1KLnfDX1L
         DsCyxetV99JPbefUL5YpwWD81wc4Pxswa1C+Lm3bLJ0ESK1KmvH2721Nas0HZS0qDPPD
         WjMLKhnpkEQ35WV5+nxM8wL8jwEUUa03nZQlkIc4GdKatlvArEFzF3OkbGopqtr6KVLp
         4jHHPKEeXs/TC1VvutUvzsLeoIAIgz6NPVQGvJ+OKMT7uvWhVvjV8jHBp4iG8e0SL345
         UDHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720116; x=1798324916;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D1trnhOJhU1XQ+W4y0PVnpOjJMm7HYFUZg+nUExEhO0=;
        b=z7e+qetqg2yxZWH+Ll5uwaFrtn7IDvBfweolv2+ioJQ0liM2S40hPM8tsx+Fm93Pnk
         Fvpfc6whJdJBhoRMfV9Kp2tjjfmeqZ3Stv5xGWfkCqeGRk1Yk7bhHdI5hFA6NkLca4GC
         sS0GQoYNtDRrxAYUU7KtFWaa+xwD4Cjum5+lzLQTCRuZ/faQFkfay7ztztQUj1XqeKiX
         gCrfW/u8+u9YCEWFqNn/yy3jk0Nry54UG7BxD+AI2yWV6VHO6LaTrzFdJM0PCipAgDy6
         ucPZiZMaWmkD+f9Jll3e8AwqdHUct/uCBcu2Ve4Sbhzx9Ex7IwH8IGCbz6aIJy45ZRZX
         C4SQ==
X-Forwarded-Encrypted: i=1; AL+hErFMUZVa2OnowkujoEre6x5ujDHJhY8z47bcWycjFEzLxIKXQlXiPiQnYaAQgYJziEt70iET/+o2gSeWig==@vger.kernel.org
X-Gm-Message-State: AB4q+uG0JzxhQikSvjkZMVtA0n+aHSX6u6AGcbu5ymvmmHI+xaWwOGfB
	nCk+7z3hMjyUKBqhbRJwkHQLAHQQWes3Yk5URxT1Klo85biTaDXgJAJY
X-Gm-Gg: AZFdTZcTWyXrZuWxvGzBvMTz/wYfP5CF/EdJ8lE6exyo6NBAPaMwqeQC8oIbjaKVnYT
	RhUtkQDyWPzm4V2Q6ONPR60ABl+fqdNJj24dPl2OSx5EIkGzthrwjNKrSQ7xFxWrs+HQ+20k/IP
	/dxkpu+Q+7jAHjVdkR/tzWfXP5b45Khm6ahk9eK04sNOjx6kcMM6ugF0D/JivMdj/AVvWkcX+69
	1/r46H9p8/SWdRBlOs6pbIc2G2AM8n/VVA1UIAtdcBBzSKLuwtUdiGl8UXZOL1tjsCe4VzUOEm/
	9c/KrNNFpugpSTFCU7GSNz0Vnel5TuXT2Ztmb7Uzw5nR4/Y3piZlyhClC3zLtvxlfazoK382dUg
	BJUu7d1VHZpBIusgkkXS/z0WZAzXhozHaEJ9P5+UlV1P0eefXVURctDm+55NRzAbbpdAzlj1ehv
	J4APU+8yjLfLqdLlx6BsHN2ERm9DuSkuT3lB3wQmlo1b3L9Xj9l2zF+wxcXclRS1PE23PQF1JWB
	LVJi5DaWybuZMl0hE+pdNFXi2y1F3mTPn6ImUKpwJ5q2+SAHG8Oj52uV0rJiOn9VnlKv0lUR8c1
	m8ArxxKDIDPi2Yvu5inJFJ27z2wmmmFGQcvo5H2QhZR4ROlREqD1hwE2Sr6qQpWrz5GEn8HW1Li
	lTREWp6oNJhe7xx/ieis9E7rGSQBTh918adiNJ/c1sRTC13/5sLko37VWJno9fW072kYFOq26V3
	vFyRiz3wVJnzutdC7/o7W9EtsEkcbYsAV5XWhPuoLrJovsGdDZfpDrm6A8QZFb4v0DRc0a3Nrs6
	GD4
X-Received: by 2002:a05:6870:9113:b0:491:6c73:817e with SMTP id 586e51a60fabf-512154df395mr2145385fac.5.1797720115845;
        Sat, 19 Dec 2026 14:41:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:39 -0700
Subject: [PATCH v5 08/25] clk: tegra: Restore the power domain only after a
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-8-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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
Cc: Prashant Gaikwad <pgaikwad@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Ulf Hansson <ulfh@kernel.org>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: linux-tegra@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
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

