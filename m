Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147977;
	b=v2ALqV8HgWFvlqatc+ORyyMM7RoDqdwbCc2hE1IgBXXzX4MGr5DXgmHupIwZnp7L+KbY
	 0tTxJinNh2nd7MW3QGuHQ4m/X/i4QVZDYp2orY9gT3vceQisWKjzw7CkVc1Dcm3+AJb7z
	 idqhugtNeAlppSitCaTQ5GRQseOpqwqWyye1gY05ukpdMjSrwD/9q4jOj70YPfD4rrsc8
	 8OW/N8NAgMwu5AylJODEUZ/3zGrLX9miZxj8APq6LyMGZoeZkzFLEkvfhzryD9viqoQ2R
	 20je4NDDxzw5k/DRRaMDxWiTN7HE22LAmYK2PpKfX1nrkQyhjyQAsiioSNQK6A+L+9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=BHFZjJ1Q0grrlmBX2kwyVnfV4zpNHcK0zgRGbtE9i3U=;
	b=NF28uSsWXn1/UE+18g4Uw04u9VPbFzv+O0FqHjdqApfGAZggmR2/e6SNSEqUHMrn8445
	 ZbA7jp/j+alTVp+7Khxx/l0mNjOgrAuPvxMOk8rlwGHHwGLDSfkS3FZJIUrRdJ+8dG3Vo
	 V3cE07sC8l2I3OixQ9EK7NmKCHgBD5ttr6j4klYVE4D6WlkMNM5HztmKuhiGkOkRgssAt
	 K9j4tTjydxZrccjLVUJKL8LjjXyN3WHXMe6CLlOtdjlneuepGon0hYgVEMzQjGkYEhRmo
	 RO6vi8x/ZfDINibiKIXHj+zeJZrZRPSKUgCc0gdwtknmTAyG1Itdp5f2f1g9MUvE8tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HhA9MHpa;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9BD4606A331
	for <linux-tegra@vger.kernel.org>; Tue,  1 Dec 2026 17:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9BD4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HhA9MHpa
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-491846221ffso10622028f8f.3
        for <linux-tegra@vger.kernel.org>; Tue, 01 Dec 2026 09:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796147975; x=1796752775; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BHFZjJ1Q0grrlmBX2kwyVnfV4zpNHcK0zgRGbtE9i3U=;
        b=HhA9MHpa3T9yhWPa58Yau3HfmyBkZTY6N02hYN4YsbvRoybadln5V9UkzZ7FAtctEk
         gjTS4gf9MzW6JKu+pXS3iDQMItxCTQioZjfxAIUjXn+K74eN7Ue2/DEeQZGxpbqjJ5Jo
         UqWRRttLDGpMEs+D73JvZLSir/Cw27vLVnwSIm8g8udvo8i5LiariYA+tzrDFXxEjYeS
         ITfvvcIJOV5la+vGy/VLbbcz5s5R/Z9rdSi0Bw5T7YH+XXu98pL8Ed3Clp50RfNwchME
         KguwHp9doKcRVR07SiwDQ2+CTqzbNUbDnvaOTcKghEhcxxtUU4cFyY23PpgR5zg8ZuT2
         0uLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147975; x=1796752775;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BHFZjJ1Q0grrlmBX2kwyVnfV4zpNHcK0zgRGbtE9i3U=;
        b=Iu2W0dwudZStAMVlxnfmQmaP5IaXgzPc3LHQFmZ+sWxIhTy3o5BrqDTLHbJPThZFJK
         7bVtaY0qIjjRy0MxYyUfWoosYO9TUlunZbiY5zzGPA2OO9kiAg7WvW2pMafHR5P+cmKc
         bgOYIfaS6Zb2w3dsSKEhN8u1RdTAnDd2hcYGBYFLorxGNNNjJ5jEFta1KdZOGUcD65Tf
         9VH7Ax6eqhEzlp6AdoPJdfwSPSSpLuzlxcerjn+yCtlUDRWdPejIrRb3aPNGWguUsNL7
         yuFV9xRp10pO6Mi3n73YVCnGu6tYndr2aA/5uIaGmVp3W/mY9kIOta8qQ1oXiXsHmhCZ
         x3Bw==
X-Forwarded-Encrypted: i=1; AL+hErEI0n6pzgq/G/Wsv7j+QC9/uESheUvwcWNEF+cWXVd16p2IUnx0q9unvwaDXZrgcn/vEdt9noi0FvzeSw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8kaRPO1sqzbYH+zdfT/nZAwCleB6Wso0E/ongShJG8kLIUjKHu
	meNGkIV7Vd0y4HLjx1d/r9RFjHZILqUI89jFqugA3zN49rSpiE+UqitdLgzITR+UkzE=
X-Gm-Gg: AZFdTZdXXRweoXhKSN754n4NKBzBN4AjRK/sJp9lyhe02T/l7YWZ880JuasYoc6ydLm
	27k0+I3ABzrjTeZny7zzMiKN8I/APxf6Lk8ILR/E6LqdIJDOS542FiyONm/EfTgAVOTTb9EtpAS
	5mJ7zt1Ii9YB7NSm9nlBSAq2NkVEI9g/VI+d6+T7wo+xd2hWmQanQkKWglmLUyYlQkHrEk1Qh7I
	pFunQZIomodZ2VIO1U/ziaH7i8dxxcBURpABsL/4+ExubAVGVsXo/3B6xzSKamQ7SLKjwfIpgIb
	H81f6uLnahr9OcQfpE23qYTGStB1mYmss8u1C3WoslSEvgj1ziN7UAouZu0F7rTeNbWcVc+L+Wo
	i528PzDxgC2HBMSfGczUvOE6Dl3Ce2b1HYkMPVXOrND3gdXnbWgCxQ/ewOgpZqD/fnXgPrDuuCB
	k/0CE61A576+nshK6jHde6SZi6ozZv22cwj+tTLr2nc5nFYMHmDPxpC6765g/8kbyTBWimeDYy0
	kM8hEqFuSvEP9JWZ8AHj1BBgEGB6uxoB+ZEM9SjflUGJoR9XRHrKCitYDIwkjnBoBwgAyM8xPI8
	ofBL8TPkPvet0j+pIiG+3LkcYfvk+8p3g+osSDvvSmeamITQ4CZd8PQStnuAf5DkuYVkrBN6zvQ
	PqB4Fb+Q3LW/vRQ==
X-Received: by 2002:a05:6000:178c:b0:4c8:1a8:1fb7 with SMTP id ffacd0b85a97d-4c801b762dbmr12220061f8f.10.1796147975195;
        Tue, 01 Dec 2026 09:59:35 -0800 (PST)
Received: from localhost (p200300f65f125a080096efb9fc8f47fb.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:96:efb9:fc8f:47fb])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab6b110ba3sm60019282f8f.35.2026.12.01.09.59.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:59:34 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	linux-pwm@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] pwm: tegra: Cleanups and .get_state()
Date: Tue,  1 Dec 2026 18:59:10 +0100
Message-ID: <cover.1796147495.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=913; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=LMbdZuP9GR7fOtx3Id/fr0eDZXed2owrqcJIEpiMBWw=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrDwrv4MwbvugXQ1+TBqr6+636CxXkD9dWwY9u/ B38CX+VA4yJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaw8K7wAKCRCPgPtYfRL+ TqoVB/413UVlEXJkibox1E5cW81VyKOkuJJ6/91VeLWRzUh6mCjbzdWTvfofZlDh/SdyIWXkSIa rSHqMVPufuyvA1f27ibHPEBJT4gabcCyC1tSHBZWbWrudWiVlWcti2+dfDDAWi62DGSzQFCL1Y8 +wcU+8PZm27YTveCMR/+JN1TNx6hGdIDq/jx+xJFElSokZpKLeOHXo6hjk8/yBrk5A4T/D9q1jY oOjczkEwgJGii8NI3J9Mb6H/OPrUAq7+e963OIR9ZInNiPiMMxMZm610WLyXv9MgN7T9/VDOpe4 Vd6JBt14i5rLx9HawBL/oF926P5biMNEu0KeI2SJhKoeJPVZ
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Hello,

compared to v2
(https://lore.kernel.org/cover.1789741839.git.u.kleine-koenig@baylibre.com)
I dropped patch #2 ("pwm: tegra: Check for match_data being NULL") as
this is addressed in the core hopefully soon
(https://lore.kernel.org/all/cover.1795171088.git.u.kleine-koenig@baylibre.com/).

In patch #1 I dropped the comments that Thierry objected to and adapted
one error message wording (also on feedback by Thierry). I dropped
Mikko's Reviewed-by tag because of these changes.

Patch #2 (= #3 in v2) rebased cleanly, so I kept the review tags I got
for that one.

Best regards
Uwe

Uwe Kleine-König (2):
  pwm: tegra: Make use of dev_err_probe()
  pwm: tegra: Implement .get_state()

 drivers/pwm/pwm-tegra.c | 85 ++++++++++++++++++++++++++++++++---------
 1 file changed, 66 insertions(+), 19 deletions(-)


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.47.3

