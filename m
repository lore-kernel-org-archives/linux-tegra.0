Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190159;
	b=KfTz/asJx+d2lEK5d/taOQvzjcqaoSV+oUaRTNukriKWTj1OwP8OVSaoP+lkHWGScVhW
	 yx3+qiCoYOaP9zydQw81URLGzWqciTgxjMeU99YWXkeSs5mgq02fWzhN6DwqxN1JM7x+l
	 KD+IKhLgM1GL9gV13jz/oNaYcU8xckj02IHvPkqyiQy7e0maq4RLjRyqdF8mbtcHQtLR0
	 sTBEo+9FSxvrdKUitFnA3YBXWW8cha7wGkSnSKpa0r2o1miPG9kPhre2zE0k19w6Xe4M7
	 9/eqeO9EHiWjj1tsW7nL08Zr6SParFfhbsJO/Em9cSDnMsgcGYT5F74NGcCvzB1WfHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JTaVSLY74zwelFzJHOUehIB8ApoQjNRdS0QwNrIdpl8=;
	b=lLMUaP6OEp0G8CVr0KluQjaVakURj5aORfw1+GHkk+zoZ12H4YznRioVZhnomJdVcJIa
	 uxWhqjKu0RBsV1HxDC5JEiP6ecH2Yx1fxrQWf9tY533ZvkBbmjFzcQw5sWP+w6ORQLNGa
	 EitXtCk65/4pNPUPWJ6bQy/3KhLLKNi9TGCqL/la7sC5DCBSnKuVRmwYn3WZdImHSrRtL
	 Wu6tIowGaXToK7YdN/YwOmEfQSglCfdb9nvV3XzUcAalMtt/mL3qbf+UYam9sKh1gADaP
	 /ZJ1G00yETASrBmJ6AiuURNCMRTZJtfd1KU6kaq6+ivF70AYPbWhC7JnQF16oOgT93Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEkVwiGq;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD243606A32D
	for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 19:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD243606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEkVwiGq
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492690dd5daso1946928f8f.1
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 11:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190157; x=1797794957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JTaVSLY74zwelFzJHOUehIB8ApoQjNRdS0QwNrIdpl8=;
        b=oEkVwiGqhX3zRGYxMURAr1hF+pCz3LxlPtTIACT4juVZnoUJChy6q1vRhLN84bXSFf
         GXbV7P+lnmBcqBRasPAR0xve3+8tL68H+3V4uTac01BF9cTwRXwX0X23jszv6wZCOoNB
         INzH/XQMMn3iFUE3XgrqimaB3+y1LK4TMRihOb6c+Txx+0AZIl8pM2qx6i7TeK018DA6
         eq3B6iXnzzLwKW6oO/swdEShdb++h9xsxssrvwhI/fZYiGqbGXjJHSTKKQtDukNP/6yL
         xg7ipdou2rwNWMngoWnAjs0YvRMtGyd6q8mu5goZwwDA+SB1QiGrtFquqoSi7uGZ0OwJ
         Z0UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190157; x=1797794957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JTaVSLY74zwelFzJHOUehIB8ApoQjNRdS0QwNrIdpl8=;
        b=lIJ2+3psrj4FtAWzsSzR2ROcMmre1NfIuxL0vBo/hPn0OHalnHyxf0C/ys9cd5Sov+
         yTZ/dyiBz7DAz2i2rYgUCkDGnhw5tjvy3La/LAN4N8vJ5p3zm5WGsyZl3rUFt/9BQXuk
         PhGQcmcE+RJcNpvMtlZMDvTBBxW3vmznmXnBG9qfHqsLqK4t9TgaLp8HPZvvs5vfrdwy
         oOx0s0w6vhohqSkouPkTXGXjGW6P9fJJcnTt0Pr+2LwBrxzyx2rrvCujInHUwj4UiEZo
         GWjNmEl3jn1A+Zz/wJ9ybibR7boDBZ0XPdktCdxqb2I4M9wwCACS+Onf+vlMQ5Ia4MHt
         ILGw==
X-Forwarded-Encrypted: i=1; AL+hErEQLjnQAHr0SolQ9gtGvtpV3N3iro238XSSRzkmEpEUCxc2YBn5tlsapnsDxHMcztUZyhW67nKrNA07kg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFBaEd74GM4g9TksdEkDUYTcgvr9p/yMpU8ReoH4hiFljlZ7njZ
	yenz6MXulC/HOvMDpSEGZz6d646STEUIragArY1FBRKoEpdvF9HGIdJdq+O6NDeJzW0=
X-Gm-Gg: AZFdTZcXuvUzKsABz4z6TgYgR01mejW/fQ/kDDdVDw0FlluDbeIkAIrxtXioEK5mBtb
	5lsOhCP0X1gxr+SNlpYaST19/0PLSmxV+5YlaJtiLWN2T9/zjONT55BM0Bx5NqMQCqbE29xxzVl
	9ioUzVj4tFIlk75VaenEZ6Jc8bR0d9w6+Auj0+PEdz97LdX8pZfTbT/cNF6bqiw3wRcdCH4APRI
	J+MGIjyr6/2F7n+LR4TCLdHNQtWezz/SM0uVVvtS7MPEkdriNYwnSZCeJ+5duHn9fEHcWAElax6
	I1MOAXawxtMreBrGJ05sJn8U2MjjZ5wO8KCny6W+ug9NvXRIVp7UiTkdZ2sGaW+h37HCWKLZ8YN
	tgSe5HlTtYXGEZa1ldDk7Y56l2ZBjQRLQMTclzlvmHaTQOC1Ghf8dwLJdXNkyDgu0C3YtpMbJjI
	3Y5vNiNJSlEPkTSReG8Kf9OyrpcrgjpFg0VACYVkYAJi0antJPp3cWypA2w1E7TtjJUnjEPPUs0
	y3O7X7jIq4tE8sy7a5FZzN8Q0x0XisHYiVKw1eY1+G+DA21cpejF5DJaiol+f9UO9EJTYc4JA6B
	wLF3qESKQZGn/mdEoGymfiBjGAoPMsS4Q1w0zUyECwySbXm1LDuoZeYHYH0AgInN3aXKYTziup6
	uBVEA
X-Received: by 2002:a05:6000:1aca:b0:4b7:6ea2:54be with SMTP id ffacd0b85a97d-4e558334689mr7521882f8f.14.1797190157099;
        Sun, 13 Dec 2026 11:29:17 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm4998180f8f.59.2026.12.13.11.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:29:16 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: Dipen Patel <dipenp@nvidia.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Kent Gibson <warthog618@gmail.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Josh Lafleur <josh.lafleur@outlook.com>,
	Alon Bar-Lev <alon.barlev@gmail.com>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	Eli Gavril <eli.gavril@gmail.com>
Subject: [PATCH 2/6] hte: stop delivering timestamps before releasing a line
Date: Sun, 13 Dec 2026 21:29:06 +0200
Message-ID: <20261213192910.2934104-3-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213192910.2934104-1-eli.gavril@gmail.com>
References: <20261213192910.2934104-1-eli.gavril@gmail.com>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

hte_ts_put() asks the provider to release the line before it stops
delivering the line's timestamps, so the consumer can still be called
during the release and after it:

- A timestamp captured during the release can be delivered. On Tegra,
  disabling timestamping on a GPIO line can capture one, and the
  consumer sees an edge that never happened.
- If the release fails, the line stays registered and keeps calling
  the consumer, which has freed its data. This happens when the GPIO
  controller is unbound while a gpiolib-cdev request is open.
- The secondary callback's work is flushed before deliveries stop,
  and only if HTE_TS_QUEUE_WK is set, but the bit can be clear while
  the work is queued. The work can then race with the clearing of
  its callback and data, or still be queued when the next request
  reinitializes it; either can crash the kernel.

Stop delivering timestamps, then flush the secondary callback's work
whether or not HTE_TS_QUEUE_WK is set, and only then release the line.

Fixes: 31ab09b42188 ("drivers: Add hardware timestamp engine (HTE) subsystem")
Reported-by: Josh Lafleur <josh.lafleur@outlook.com>
Closes: https://lore.kernel.org/r/20260930-hte-crash-v1-1-baf61530800a@outlook.com
Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/hte/hte.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/hte/hte.c b/drivers/hte/hte.c
index a42350348213..91ad2492d8c8 100644
--- a/drivers/hte/hte.c
+++ b/drivers/hte/hte.c
@@ -190,6 +190,18 @@ int hte_ts_put(struct hte_ts_desc *desc)
 		goto mod_put;
 	}
 
+	/*
+	 * The release itself can produce a timestamp. The consumer can free
+	 * its data when this returns, even if the release fails. So stop
+	 * deliveries and wait for the callback work first.
+	 */
+	spin_lock_irqsave(&ei->slock, flag);
+	clear_bit(HTE_TS_REGISTERED, &ei->flags);
+	spin_unlock_irqrestore(&ei->slock, flag);
+
+	if (ei->tcb)
+		flush_work(&ei->cb_work);
+
 	ret = gdev->chip->ops->release(gdev->chip, desc, ei->xlated_id);
 	if (ret) {
 		dev_err(gdev->sdev, "id: %d free failed\n",
@@ -205,12 +217,6 @@ int hte_ts_put(struct hte_ts_desc *desc)
 
 	spin_lock_irqsave(&ei->slock, flag);
 
-	if (test_bit(HTE_TS_QUEUE_WK, &ei->flags)) {
-		spin_unlock_irqrestore(&ei->slock, flag);
-		flush_work(&ei->cb_work);
-		spin_lock_irqsave(&ei->slock, flag);
-	}
-
 	atomic_dec(&gdev->ts_req);
 	atomic_set(&ei->dropped_ts, 0);
 
-- 
2.43.0

