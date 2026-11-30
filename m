Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067359;
	b=w3njRuJhkWsJ3/iXr+ZSAHqPsUVw3RVghXPuPx7o7GbQRfe6LAtnGWDmGwtqFRfkwxVL
	 +Ij64UqnwETdH2JFERfLBcTpPTZz32O8j4jQ533Qc3gCgdPoXSMMxcDnQ+Vw9+v3c8xKH
	 /heKYByk0a6zogkoiW5kuNLeKWC4F1GA6XNuzwjbuA749wSiouxSo8y6t9E2HZcAny3qs
	 nSUCjknIz3kyrJWco0lOEHKjUe926RJgCluco0lJiRa9gSmHr+UdB088+8Ue4ux3PwAjB
	 +HIEutOR6pSrlTGT6T4mYhXvxZl5rd6W7MbR141uc011ZCSvHoxYv10eTXgEddiCorw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tSSM6nht+NTGrM7GgLLS0Ld5+W7hdaa0w4dSxDY8SL8=;
	b=U+eO5C+IujtXdn59vOaRE1oOTPm5fCfNwlNTjdrJT24Wzflgf7LLFiQiQ3ZJQzTUT402
	 ugg6IFEDy6za4167Hm3Y8Tz9PqMnW1awyrf3fZVWHZkr7f++b7u9L9PZzxj/jjAgmb73t
	 Hvd2HhHIPQhfuVpvaD/kP2/lgGIvp/grv5t9fs+Tv1ymBLBhRwivom7rTLQ8W20cM28lQ
	 cEipPDnC7VQfayYTdZ05kbmYsCvdBGVXjyvjeB0NGmTo7HXpm6fq6Kxr5d+pTdAlXTB1L
	 qb7x09lmOlHjoE5nfrGIyKq0e05il1rQgVoMQ7i9OC5mdqKqDTKMD1EDbO9XSFlwcYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRk5VduN;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC54606A320
	for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 19:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBC54606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRk5VduN
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so4832825e9.1
        for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 11:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796067357; x=1796672157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tSSM6nht+NTGrM7GgLLS0Ld5+W7hdaa0w4dSxDY8SL8=;
        b=ZRk5VduNrol0grNIGdpmpHz1JjRtnARP4ItWFLuDwTX+xB1LG+n1haVTCA+cHxpuId
         dlvkhbiEZfkQMx7+AXEIoTVpLGeQkKGtT4+fUHxIuh/fiSanyXHYgTuGq7utN1gIZW8C
         aar2utFOnFPmpjcQ197XZKsYKjfZjX84M20yldCVE9eTtKQ8ard1YPGEympz4jbj14ap
         KaNXjcer34JFvk5vhTWjQDL8fw6mukz0SsBXkuMAKlLXL7ht5Fn86ry5zYBDXpW84Krf
         ybQY5G1zYm776tBP9zh+s3TOZA5jB25KT+dyOFhGIySwgPaIlScwYtYyIZCyDXbNkCKu
         yN/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067357; x=1796672157;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tSSM6nht+NTGrM7GgLLS0Ld5+W7hdaa0w4dSxDY8SL8=;
        b=rNXKZMjPRQ3MaDtLWvu7Dd3Yd4cE/7Q/gSjEzI4qT9R6xol+ZiotG9xjEMUz5a3sD7
         9c2HtUed8fM4Ve3NI1Le5TuO318xysF5WzwepJuDFX7C21cg4aml/gF4Klgyuc/5+ex9
         zEaxyXM1LYsHO+lfja4uvCKQSXweW7rICA0XoluTtyQEu6pGP7st/xBBZ/Bao7XwU/lv
         4+E4OoBa39EUu8chVJs6QZ1ocxuB0bDW0PCpvwO+x2/fYJzI4O+kFK2/pM+Ia0xplLsF
         WsOJcVHFO1myJKjVG5HCPDi6SVJ2YYlpwUFG9nw+YMarLNA1S+B61CAolKE29C1z1BBk
         ksXA==
X-Forwarded-Encrypted: i=1; AL+hErHP3bTnhUWxwrphliRcFK4B8FYq0f4axqR5KDjmT1GZ4a2E0IdMIZoCTkcWguB+M7Ty4VwQCvhuSVn5ZQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8o/O/RYLFLZqXohMW/zxZlrBU4ZyW8snOslvdZH3HA+6hprVTg
	DkydlAIpdKZthEYTi9EHFSylwvybmZblbwhnvtDylYB9r4LYyjwrOqJ0ZFe/eW3b
X-Gm-Gg: AZFdTZfOiXWgOH0sh2j0g0UmQOeaOq8iRWU8l5m0a5IQ3JhZ1CwTtq2N0xJ0mbvdRpc
	AZ78dd1oQa1l/6NRb6JIEaW4ezWrOp14185fGqRJOnq28wMw9AQAvjsGouNjKV9u46DLcC5gKIY
	gyvP6Y+UCkx5iPziDZReCsTIbYsywE21TAntdiQi4fCRkBEs8/+/GPdr4qwq8ZulDk7GZ1cOs1S
	juoefbtA16RUL/2QB/prvwq0+iGE5xMyOofmfty9O7RSEdc1vnSwhGtWBqr6DBr7sbNHaq23qHg
	f7jp3C//fVbETTuztpA0VcuBLuHJ1v3RvuAzQ5KQJMXemiz5M+1ZJiBZo4Ph15yGCKYL6i1yQjq
	CJBaCONMa+PZm/IKbXMeRupOx3nHAvLjQHKMYLF2VNJCHWgpE1MsCRxWIXeaWTztUjFNWYv9gpJ
	5VA1vvmOgg/9ZBm+yD3dl4oZKHLJX3xnSmWgp+JTl5gyKt0Qw8TGBVoJCXuyFmVmbtCPbTScx8o
	3rrHeqzflz4jxKylcUtJJy31AvsCvu1TGSXQZwqoy8aL7u9w5u5KApCKBKC4bGsqI1b/JB75LPM
	sz/TQHdnNgXFqcycloikZpOW/IIt93mgS5dXRBYGDobUK3h0wzK6mT2gBd2w4DrlcxSijjTmJ5M
	YikHVvYfDORpYp/QUFV8ZpDRDHlSCNEMNWOdFvRBobWZhhw==
X-Received: by 2002:a05:600c:e553:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bb94573c9amr478676045e9.2.1796067356839;
        Mon, 30 Nov 2026 11:35:56 -0800 (PST)
Received: from windows (mm-184-41-213-37.mogilev.dynamic.pppoe.byfly.by. [37.213.41.184])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1731150645e9.4.2026.11.30.11.35.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:35:56 -0800 (PST)
From: Gleb Titov <dexield.community@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	ac100@lists.launchpad.net,
	Gleb Titov <dexield.community@gmail.com>
Subject: [PATCH] staging: nvec: use dev_err_probe() for reset control error
Date: Mon, 30 Nov 2026 22:35:40 +0300
Message-ID: <20261130193540.1510-1-dexield.community@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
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

Signed-off-by: Gleb Titov <dexield.community@gmail.com>
---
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
