Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190157;
	b=ZPuTihBhvKeL7p/j1g47VC75IRNbORrEPqmzNEoZ72D/AnfUMfII3kw6H3aciaLdUikM
	 P6ePryEqmVofLVC+yIAxIZOrkMINjJJsKYcsnX75HLRn4bjbIKF7S/t9wedU4UNl/8GsL
	 yotjm9hOYrUekORS/Uia73ts0N3O5NhEMz9SE5yLHzTx7BBGee4+11//Bp+LvN1Fc53s8
	 7N3btoQDt+XSTdrEmrxZi01irYBUCnItCqUy8zoGTrI/umN1U5xqGOLIqf6GU76xk3hDJ
	 qePqFkX6842XkIPiKVENNjrXivzqGqp9BNLvIlEixdNGBWX8Vz03hN3XPocWAamhi+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JwUl3u680a4E6ub9DPrVWF+wrvShjpZGp7cExUfBnzg=;
	b=Wl8tNWNq3iwS0RpvCDlbxZ7t8kWSD+fQqIU3oYRWj0eCLcREIXldDldv9AFj/dkASSJF
	 /UZ4Iz1DNuGDJMGOAsXx2G5JC1Y+d5Pbts/DlsLYqlDjr8IjzFNmJ6HdpLF2dZ+vhBEYP
	 1wOY61yyf/uOQ7TrhSToyc0gEYSYWl4VvdZAhegngPtXJOkGry+yMrolJGlggyMTr9v0h
	 pbpH8wnwAGBoN/4TwaE7j1sn6J64WCsVNMjpSM1Ps1Ssf+fHJgyeFpUm5uYKlL5zm8yCf
	 rjbSX5ZS3Wg7/Xw79a9fnT6rNA/BleNjcDhOEnENzRuNiIClDXTTDXi2g6VLh2n1xKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFh92rbM;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F21E606A32D
	for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 19:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F21E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFh92rbM
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso974187f8f.2
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 11:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190155; x=1797794955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JwUl3u680a4E6ub9DPrVWF+wrvShjpZGp7cExUfBnzg=;
        b=LFh92rbMNshFPRc+TK93cdG/xXKEc59ZSGoJTUTavHC7Jg1aiLoZ5R1D3OrT4+K9bK
         yp9LEg4zJu02UJLl7JpdbmXrLWzkDqVHepfzL71aqbtkI7l3vrW1w1kVAWotYkOsuHiw
         wKl3C+IZHqdiVvAKY8ZUuxNxJadJ8Qvl/BFGeBYvu4WFE48CivSiTaN70PYW81v0C3gC
         M4nEtoF7/0LVMEHEjrjDteHHB16YhipzEJzlF0roZ1mSaMTcXXmg/wFQ2GI4puNjH3QS
         4IugYedO2qhVcNkekkpTU9y3+cRvQicwriW70uu7+Oxe3M5qdf3wufQm4xsROqF2ImRc
         sUYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190155; x=1797794955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JwUl3u680a4E6ub9DPrVWF+wrvShjpZGp7cExUfBnzg=;
        b=ouN20jYi0qlBGjTM9qZopFUlBMF213zFAE8wJBt8mOO8X1dReBTfFWvJpaIAHQxfgI
         N1XwX4rWHxqoQzE/9Fi/z1EYA5HLp9m84qbEwa0CG3ZLkEv4yZCPkfhvkX1ZGCX3sNyJ
         4RnW4l6F3uN1vHiK15sqq8BeX6HDAt+qlezvRh4NEeodbKYDzgBMdEgI/BFfLiSO6ABY
         TWyolxGD+4yFOAXutr5si/58Fmn9H3sqd5BZaAS1ZvGb620aC/b3qtnPY7R74fTKzSHg
         z8MOE/bCAvB0wC1JPKJUuBBar1UtmJTVN5rkF0zU9UtUffk3qkl9h+k7aPrw3ORtUN3k
         L/SQ==
X-Forwarded-Encrypted: i=1; AL+hErEMK8ToDjKLKEE89y9L6THYCgxpC64FWr+pmsaEi2fQKiE3HHZPbnPumXFawApqo1Egdr4ITVA+i4qbtg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH3iJpmhI/+9GYAuX+ojkdFkssNiMQ2VaFnlv7SN2fv7Mg7gr49
	LRoWcxhK57LdLCZpGN4ZE4xGYRPbd0yh9fk5Islf6jXcR8wRke0dcIV2
X-Gm-Gg: AZFdTZfZqD7t2m+CLkHpCCjP9Jt1Wcf1GxVjY43qF6iVTy/pqJPlRfGruE4zDuhb3cd
	r+tLiJo+3fC0jNZV5MuOFLFKL99xXUuUrvvrlGjvlrgLMggLXu30ASStFwrKZFO+IezXuuBuxQA
	oUZrKf8rhXo2CYPYl/3I1IvC8xBIY0tbHV7JmYqmx4c8MV313oNBhvWv2uRqLBE7WuP2IAFzcQ1
	DOZaZeSs0YFGGr8890Zb63kmy4UJIqtM6uJ7oK4N2XefUi+WsJl4c55BZDzN5BAAIB1okqDgj8O
	/ZycKG3GdoacNagJiVJbW4XtF3/632m8SykZ1khhTQXRt9wmgpdNn31x3pC7NtKINA8ukKg5lpz
	f/Jz5R8XYD+8KVLx5Xjv/kCpKf5eQBLolZyPtCtjyi6pPj9o+X5KFtwbXmXKXlqSiET1aJk/0Q9
	cXOE90IiCY/YusbVnrBG23rNDkGqWNjkc8ehIZ/3iZTg3uUXnh5qNW4tIPXLsC1v0eOXPUcBl3N
	Bq8KLWKuSxhtTqGnWuufxi12Fr5Ev4X4jGEqnfZPlL/whYW/Je6pMBqsOTXqtcVG0kCiSXdQK68
	K9rMGdvp/WupP4qQ5dN2D0pv2MuAK4cK5NEZ4ecjHYhLFig0Gul5HmGGA6G8VTXXBsnQEbHatAY
	Hg4uj
X-Received: by 2002:a05:6000:26c3:b0:4e5:11ba:915e with SMTP id ffacd0b85a97d-4e511ba991amr8382926f8f.43.1797190155446;
        Sun, 13 Dec 2026 11:29:15 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm4998180f8f.59.2026.12.13.11.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:29:15 -0800 (PST)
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
Subject: [PATCH 1/6] gpiolib: cdev: release the HTE line when its request fails
Date: Sun, 13 Dec 2026 21:29:05 +0200
Message-ID: <20261213192910.2934104-2-eli.gavril@gmail.com>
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

hte_edge_setup() does not put the HTE line when hte_request_ts_ns()
fails, and nothing else does: linereq_free() puts only lines whose edge
detection was set up. The line stays taken and every later request for
it fails with -EUSERS.

Put the line when the request fails.

Fixes: b1a92e94560d ("gpiolib: cdev: consolidate edge detector configuration flags")
Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/gpio/gpiolib-cdev.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpiolib-cdev.c b/drivers/gpio/gpiolib-cdev.c
index 17b6285acb68..efaa6244241d 100644
--- a/drivers/gpio/gpiolib-cdev.c
+++ b/drivers/gpio/gpiolib-cdev.c
@@ -731,8 +731,12 @@ static int hte_edge_setup(struct line *line, u64 eflags)
 	if (ret)
 		return ret;
 
-	return hte_request_ts_ns(hdesc, process_hw_ts, process_hw_ts_thread,
-				 line);
+	ret = hte_request_ts_ns(hdesc, process_hw_ts, process_hw_ts_thread,
+				line);
+	if (ret)
+		hte_ts_put(hdesc);
+
+	return ret;
 }
 
 #else
-- 
2.43.0

