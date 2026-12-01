Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125926;
	b=BEobmMryzfYTj+kqYbppwIPGwml58hoSPndz62+m9gKj/iPOmYWJEJFmO+O/+ltXiAkK
	 tsX3WVYuEk03FErzNu4LQvhU8qfzi0XP3sfxhS1KplUN6yh09tAZIrlYEYu/FNT6usTBK
	 qdhueC+mY4gUARaqDN0agmfc2TNbRdAZocOb7QIcmjTFFqgI9MOk3ziJPxRG/XlTjg8EB
	 x3pHIKhKhU+AbzSb99dEC9IaZ2qn4wDLIVXW7XvnDFMrghHhcs8kM0Own68DX7/87dpzE
	 cAk0E1/qfHb7OFiE8bzeYMkwVKpSF88cb5PAmr7CBgxJcS6pnp/tv/F3ZEgDlbH0qBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DMdpAuiMJbWe/PxsfvLt1Z2oBHvDK69v8JcEv9NJ6LU=;
	b=XH8KGpl3GJJ8SvC9YFb6/kxQgVXHWLsrbjJ5qKg7Y/E/si2mjY4VMIc0k8ROwV7j/LPZ
	 o/2G/9m6j6hcakFjHxURkoTeU/xdurN1pw8DbrvgrgiWQRswygl5WyNa0CnZUTIsw5y0k
	 Xm/7mPwhdgrQ0Y8V1YK0xAOSTIdOQX0doLc6EUBLGrhTG6iOeN+6mjH0z4rOMvQlBp0Y7
	 7odxckM/QcOx643Epumg2CFNUNv5oyXgvUvptOrQu+GZmjBQePZ8cQWV4Q/WSBB7362LO
	 WFb7vO8ZJH+AH8idMZ9Egvda+pJ0MTjwQaeLMgzkmidvIS7vcpsQtqAc4SVCrcEfMTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bq4r41TZ;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5565606A325
	for <linux-tegra@vger.kernel.org>; Tue,  1 Dec 2026 11:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5565606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bq4r41TZ
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso10411236f8f.2
        for <linux-tegra@vger.kernel.org>; Tue, 01 Dec 2026 03:52:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796125924; x=1796730724; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DMdpAuiMJbWe/PxsfvLt1Z2oBHvDK69v8JcEv9NJ6LU=;
        b=Bq4r41TZDb5hqj0/0r7RBHwB2AcMUURvI0wh/3hEaHqN4JNaw4XSOoY0WAgPRCntrj
         Y0ycsvDcsS4pK13IeD/k1eoAQ6nPdRzo1Mv9f+AvycL/VvIWF8zbOTgl7v7HLZEuKHIt
         TYoj71GoHFvHvkwBT73cBnUqIYZFAQc/mj8ByMBI2uQxNqXAxUwkU8KkmAZgxgGgaOsK
         D5hl9EEREDvIdju8IgoiDlqi8j+D/SRO8x2VdrvQkvtVpD23/S/RS+ZKOUXwLcbThp/v
         o/udE/Ifb1ajzkyLd894d1wJDgj8FFSFpS/DIW4UhsiqyLhWmMt5wKEOD3VMVrvZ/S56
         dJQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796125924; x=1796730724;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DMdpAuiMJbWe/PxsfvLt1Z2oBHvDK69v8JcEv9NJ6LU=;
        b=u6c/Yt6Eu7VuaTZVJBqfp4nnQWgooBetUQLLOttydb4EYOFBh67IgXGoMRf12qPB1O
         4UEZtLY4G3kpSy5Q/ctL56ytm1JGl9RMu09m21XlMzbQzdtUkR7EMajsROasuMiEWnaj
         4YQ8YOJYJEY79233ntfDo6fXBOjL7m8ad0z/tqoqsGEnZrXZr+ajWCcL8LrbgyCM+Isw
         DTPkw8rvdJPwH/tQEPm/p8Z4bhu/2qccUiYku+UuDc0NRAA4zmlIuebLf3oD6+3BUTYX
         I5rax4gDkCHrL9Po2vOLkS+mjQqLVyrBJ3EIg/iF3kDbaCJjQlXBvmssdVot3qFJHtW1
         LdOw==
X-Forwarded-Encrypted: i=1; AL+hErHdQuv9eenN92ok9PeAiYoq5NdaYm+SRuYpOKJU2ieJQZ+7+nRW72E5Kp9agxqYCvO2fuyNtBwg59Z0DQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/dq2H+OPauywf9z39BvLVoBcD0s5pFK9B1tcFX/xh/ROcszSt5
	yt8mlqLfcWRjkcjjWwyoYo9gPF4BKTC1MrUPzBIRWQXQ3YsZjZqr52kJ
X-Gm-Gg: AZFdTZeiWN/AbC/hwX8uDzKNNTfos9DeOseNgetzj+LDyaN/DPcXUwBA4paobpYh2x2
	W4fW2r90UnpFJH0cQPXClQtCHJZ3t32NXdZQRwai175W+Sf7gFWOkE71ls4D2bcrccs80WVFC88
	G6mJ/E8GZ5yjs8UJCgKASYwq2wcvrtWXop3u7I2udJVkBZZpyxMOjJcZIu6QYAtSuWfG7/WwrEC
	5nkSouCfyqESL5s6+MbII060iKaTEzzQWVVgF4BRRgpsHsULv9COJQ+gQguSPeazAPDT5sY993y
	qH5vylhs5zGA4VK5cb4UoHWFaVnwLcbjfseV587anU2lSyD6V+alPA8nsaVILz67URAbibC/gZ9
	2Q6Svy20dtgRCAeoY1e7ZjHrPdXZRwiCIIlYblBRpZuajvVBXL8L8xR+dlOiYu9iwEbr+aWBXmK
	ByIPVJjj2XqJa88hxXH/QuVsBWC7j5z52YxbJSMnoVMMesQiX6U5y2gm6xMa2Y4a7lO1WqQl/Cj
	S1nbWjZbre8vubFJSh8uJL9TtMGspoqgxqjBiPQFCfdfz9ahkbFkvl7BgehEQ37UQ7qX+K6S3wb
	4PODLvgrG8B8hrrKd34/9i7nAyBV0fVglwrSFlW4XuF/PcSApSOivQZ0oHvYtnsEPjsXxXayFJ3
	On7R9vLjR09tjORldtu1ImaLr
X-Received: by 2002:a05:600d:1c:b0:4bb:9dbd:feb7 with SMTP id 5b1f17b1804b1-4bb9dbdff35mr449581555e9.9.1796125924177;
        Tue, 01 Dec 2026 03:52:04 -0800 (PST)
Received: from windows (mm-184-41-213-37.mogilev.dynamic.pppoe.byfly.by. [37.213.41.184])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf685asm72731185f8f.20.2026.12.01.03.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:52:03 -0800 (PST)
From: Gleb Titov <dexield.community@gmail.com>
To: gregkh@linuxfoundation.org
Cc: dan.carpenter@linaro.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	ac100@lists.launchpad.net,
	dexield.community@gmail.com
Subject: [PATCH v2] staging: nvec: use dev_err_probe() for reset control error
Date: Tue,  1 Dec 2026 14:51:57 +0300
Message-ID: <20261201115158.1271-1-dexield.community@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
In-Reply-To: <20261130193540.1510-1-dexield.community@gmail.com>
References: <20261130193540.1510-1-dexield.community@gmail.com>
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

Simplify error handling in tegra_nvec_probe() by using dev_err_probe()
instead of dev_err() when failing to get the reset control. This makes
the code cleaner and properly handles deferred probe errors.

Signed-off-by: Gleb Titov <dexield.community@gmail.com>
---
v2: Add commit message description.

 drivers/staging/nvec/nvec.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/staging/nvec/nvec.c b/drivers/staging/nvec/nvec.c
index b4ad6cb27..7f3b39e7a 100644
--- a/drivers/staging/nvec/nvec.c
+++ b/drivers/staging/nvec/nvec.c
@@ -823,10 +823,9 @@ static int tegra_nvec_probe(struct platform_device *pdev)
 				     "failed to get controller clock\n");
 
 	nvec->rst = devm_reset_control_get_exclusive(dev, "i2c");
-	if (IS_ERR(nvec->rst)) {
-		dev_err(dev, "failed to get controller reset\n");
-		return PTR_ERR(nvec->rst);
-	}
+	if (IS_ERR(nvec->rst))
+		return dev_err_probe(dev, PTR_ERR(nvec->rst),
+				     "failed to get controller reset\n");
 
 	nvec->base = base;
 	nvec->i2c_clk = i2c_clk;
-- 
2.56.0.windows.4

