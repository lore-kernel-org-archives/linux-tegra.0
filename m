Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190156;
	b=YccmmxpagtFpP/vzhX4htQOxNyDyZVTwKo+VpWmmn00eo4MBCH0iwf5nKg86xg8JxURt
	 MHyzDa03EmYb5xMLwxtFqwRBXFvvuzEEGT/NX/p3+PNxA2Y6dbp3JrPmHaViOJclEyjNq
	 3crsALCxiegm3iRKgWVqzPBkmx6D1t6FV1cI7hD/6PwDKHGeSeCiUBUFvd/BT90+9bGzU
	 cBwMi9LFwmrBTR7kgKvFFcAPOAXN5ZpTXBz70FVymE5lgDJBEB5jA0xoUUCjBHLL7PJrd
	 RoZ6Y4y7z4f90JIFB591e5ugN1x8N+7W6ocSpmJCWY5DF4bjgtZSrwsiwj8ocSBuWQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s9D/qvaPgFtPnGcfQ874XZhnzQWdsBnoIGscNj06RkU=;
	b=DdHDdA2RYYkMYOZ7/qfCeXvrLPTZAwJDbfPYwuUEbrY36nFhDwn38WjxOztPf0+fc4pS
	 nll0X3kI1puMglVHMQZF+Zuul13k1o09J06f2MNL29gq7rF56O8zpUFhHtYRhUelcNQe+
	 ttEYfxEh+r3dzLtdkwodQBTsbpG05mnPRBiWoCKshP8Fk/NwKGp0YKjEGv0Bav2GWpKVW
	 JWPGq+UO5dVZHS3Gi65x34Ru0Cppw/JQWtuJyu0RCZ5Wzc8vQQ36+CiFayJvUAvPG8kH3
	 F7LnYNvJgSZ/xMrOQASWPpqgLP0LFroBbBVKTutSIJtJmDJHbr0chIQE3IipijGyXRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D6x7p2eT;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B19DC606A329
	for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 19:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B19DC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D6x7p2eT
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so11207555e9.1
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 11:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190154; x=1797794954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s9D/qvaPgFtPnGcfQ874XZhnzQWdsBnoIGscNj06RkU=;
        b=D6x7p2eTyiawb15GgTJs1+Q3R3bmSIuFZu7hAGMg1avJAkYl2Zzsb9rzjClZ3viNug
         wz6NQ2gb6gTkAfmb6CuiIpH4TcXNe5vUgFkYTIntT1OU/sPMKjfI0mVS/IhfrikkV/YG
         37Qjr+cjQyGi03ctDmVZR43kVLCQ1zAdkQDFKjMGNoMx40/vEgKyBX5tZ6UA/65jhrv8
         HyvuhnKxYjuJ1Vo8/0Fz/eZ4Opi7mMm5MfEMiBnuX3ucJ0R2d0sDvojVPOrbN1ulhGIt
         Uc8H8sSWiqoFkPP9bBL2wToNatB9OeVFM4w6JekAJgCrTKKdiNt3EhigeSUj+dVNQ+xE
         5tgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190154; x=1797794954;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s9D/qvaPgFtPnGcfQ874XZhnzQWdsBnoIGscNj06RkU=;
        b=Q31HPTGVwU3OR9nYiAW9a48gE29aTr45C+GZemJtmk79DVDih6VxGU2Q7COF4/Vbxj
         6ketwNjiwLEmPx53jmWqXYnd032P5xMMmspNu7+Oig7aJYcRzBQNjLrs2034NDbtoCNv
         Qw5CAC0KzD6nOsNbxruR/02Sef2B5fYvZf1h97GqQcEoR7klQfqZIi/qjF7qvvjsNP3Z
         YMNCYEJAgJIRWRFtWdS1XT74Q6aUMsz91DgjcGhDAGudppPosX5SVIks8f352E6rlIFF
         0uZLG4JNh7SoT0QnXY7yoRG5gc12Go9tKlHxt1JEaRFjM/m9GR1Ryxa0R05vQYDeul+d
         1t5Q==
X-Forwarded-Encrypted: i=1; AL+hErGm1whQvuf2Ij/m0lagye7ehhOqXp13Uy4WMFA1ddwsAjw1GxludCJcnG93hbPZrY+BnCvLk4v9YCX4bA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/b3X50BnkIqx/dA76dprSnISkPMvACSgath6FFVuUVzIIcjbtz
	oI/bX5naO8ubasCamJHziZbNS8LUFwV5eorwRfcHTJ8b3cR01+kJUFQZ
X-Gm-Gg: AZFdTZe9i18d9OW9yWwUYrSsmVVpivgFUczbSQW3KacwVPqvLRfrO7SU8wBmPNxLw3f
	G1uZq1rm/EzbHdPYRtYpDlaiOLS+D3Kg6QT2cGF9QSl78eWdlbbfRPvBbF5ZGry68dq7PrFWZj1
	8d9oA8adp4gDWsOk0XdvAqFOStnpLs72TFEVTqc7r9kOr1hYVkPiR1sPO8sohDBdHCqnXAv1ZK9
	gKwr+oH5kvXTRQKK2clX0LEcmBxT8+GrZUmMlRrRAfgYHG6I4wTwXKhD5nTGteeZmshQbJYHqhG
	QhwkSZOKr49gffiaNGJo+oY1AmIuTuPJd0caAfjNSDNSrfVWToR4FhEJuDtV/jbGkUmrv+AKFGc
	554cTxfhZMZ1EQoa2OR22ikpPCcbogSvUqsSmrz606eBA2PSVe5j64jQeDssVoIjL+EURtbPAVP
	uS/BVMNHyTTwi41ZVA8k7N5FL19ex3puinj4LHKy5svAFplxkTaKPrG3tk38dy3zXu/N2i4t9C1
	fKTi8jzXnYMULXhKTKk+iiNdpDBoUWczL7tBZ0hD1SIOWOhZAJhmIRx+CJ1w1vQK2tgLHBwYes0
	0iujXt4YhE6i/BLd1Io1ImVXvFeWnZI3XmZrI9oqybXf78BfiElhgoUJc0mOdg3LiRai+ogPa6n
	wt18uXg==
X-Received: by 2002:a05:600c:c173:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bc34d3e59cmr83291805e9.6.1797190153883;
        Sun, 13 Dec 2026 11:29:13 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm4998180f8f.59.2026.12.13.11.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:29:13 -0800 (PST)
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
Subject: [PATCH 0/6] hte, gpio: fix HTE line release and reconfiguration on Tegra
Date: Sun, 13 Dec 2026 21:29:04 +0200
Message-ID: <20261213192910.2934104-1-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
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

These fixes came out of testing the HTE CLOCK_REALTIME series [1] on a
Jetson Orin NX. That series depends on them, but they stand on their
own.

Patch 1 releases the HTE line when its request fails; today the line
stays unusable.

Patches 2, 3 and 6 stop timestamps from reaching a consumer after its
line is released or before it is enabled. Enabling or disabling a GPIO
line in the Tegra GTE can capture a timestamp of its own, which today
can show up as an edge that never happened. And once a request is
closed after its GPIO controller was unbound, the next edge calls into
freed memory.

Patch 2 also fixes the crash Josh Lafleur reported in [2], where a line
is released while its secondary callback's work is still queued. Like
his patch, it stops timestamps once the release starts; it also flushes
the work whatever HTE_TS_QUEUE_WK says, even when the release fails.

Patch 4 keeps gpiolib-cdev's seqnos across a reconfiguration, which
today silently drops events; it depends on patches 2 and 3. Patch 5
stops the Tegra GPIO driver from reusing the trigger bits of an earlier
interrupt request.

A failed release is still terminal for the line, and the unbind case is
made safe, not recoverable.

Tested on a Jetson Orin NX (Tegra234) with a 1 Hz PPS, on 6.18 with the
patches backported, with v2 of [1] and without it. Every event had the
right polarity and a consecutive seqno, also across reconfigurations,
and none was captured before its request was enabled or delivered after
its release, also after a GPIO controller unbind under KASAN. With
patch 3's filter switched off by a test-only switch, spurious events
reached user space; with its wait in the release switched off and a
delay added to widen the race, stale ones did, but not with the wait on.

Not tested: suspend and resume, Tegra194 and Tegra264, the LIC GTE,
debounced HTE lines, requests of more than one line.

The code and messages were drafted with an LLM coding assistant (Claude
Code, model Claude Opus 5.5) and reviewed with two further models
(Claude Fable 5.2, and GPT-6.3 Astra in GitHub Copilot CLI); I reviewed
and tested all of it.

[1] https://lore.kernel.org/r/20261130142435.1292201-1-eli.gavril@gmail.com
[2] https://lore.kernel.org/r/20260930-hte-crash-v1-1-baf61530800a@outlook.com

Eli Gavril (6):
  gpiolib: cdev: release the HTE line when its request fails
  hte: stop delivering timestamps before releasing a line
  hte: tegra194: drop timestamps captured before a GPIO line is enabled
  gpiolib: cdev: keep HTE edge event seqnos across reconfiguration
  gpio: tegra186: clear the trigger bits before enabling timestamping
  hte: tegra194: stop GTE capture before disabling GPIO timestamping

 drivers/gpio/gpio-tegra186.c |  5 +++++
 drivers/gpio/gpiolib-cdev.c  | 25 ++++++++++++++++------
 drivers/hte/hte-tegra194.c   | 40 +++++++++++++++++++++++++++++-------
 drivers/hte/hte.c            | 18 ++++++++++------
 4 files changed, 69 insertions(+), 19 deletions(-)


base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
-- 
2.43.0

