Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130782;
	b=P3Hmh2F5hayZC/CWOVij9sVIQyHdk2JBiwwpCL2EEQasoCxjJYe4+6+aWGWGlJR54EcU
	 kMpWosU96STVllb9Lhi5Bfs8DuuL1DMpccOlQClZY+66RLcyHC9iqCr6hLAvgagcSo9/b
	 zNPwglgN0EWAeVM5HoCXbbR+6X8lKKxwpDux7Q4HVM/ZCnFP9xi2N5wsltYlxCUauLTe5
	 guqfsWlOYW7BcnLr2CLQynL9Jg+YLLDL+B5QimZpXBgLQw8KpO616/b/TIrPKcUNJQnGG
	 ZOL6MqdBSCNBRa9gfphTwzdYQcpSA0A/1uhYeH5im+2bb+xxPY7FgnQsgqKWFYYyjqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M/GqzrnidV8m3ZSchdyQfuXxIxZxldiU7FZM0Sv5tO0=;
	b=KdvrMOZ4P2NObou4uk4nzT8ar4qHP+6fmyEkVSWbYuaE1JHUxzYoVx9omr/1Fm+O8n/p
	 m4ioPhg7Bf/aoLH9Wl+rpUrCwCmytqYdWLfe90nL/vNPUFYE8iVp8yaxfzEb5KWWoj5a5
	 9IKPm5Us+Y+Uc0IZ7VE0McKJ081U8TL5qTWaVHwi49dnzimUSYkB/31J5VH5RJYadaCad
	 oF7acpoFlZOvicjpzaP9/l83pp/txPN+TF24Pjshx0lQX1oQX3is7tMB9jOiz96AmAdNz
	 TvcaEe5tt2JN8LNbxvz/EvxrOysVCzXKpCMx8rTSECNJGl2iJuYqvra+7BUVDYo4CSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EbmlYWE0;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC27C606A327
	for <linux-tegra@vger.kernel.org>; Tue,  1 Dec 2026 13:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC27C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EbmlYWE0
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso26996585e9.1
        for <linux-tegra@vger.kernel.org>; Tue, 01 Dec 2026 05:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796130780; x=1796735580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M/GqzrnidV8m3ZSchdyQfuXxIxZxldiU7FZM0Sv5tO0=;
        b=EbmlYWE0v1kWaOJ6xTtbfotS47PznYJ9m2laxfvqtmWXc9BboQUke+RWa80gUkGoOU
         PY51IpJYzCdBgy3YCj/oBf9MrKehJm+U+w/Q2PA+rNnRMmBDESh/H5eZL1FQSG9GvH4y
         yZxtqfayA/gir9uK6HvzHtCggHcXZUO9HKFdiG6YUFlBkt5fW8zudGde1UHSAJHQKD4Q
         Vt4d7XXe/3eRSdqqqWsLLxHFdoETBGoHTBXpkFz46wZhKj3NwicAW3a9sPzGyV//uxmn
         /1xxDPxKFVYDdB+sxSKJ1N/fD52tAezUrA/hu3oeoHyEWQX2CaUpx/uCQcKoBsDzdj2f
         w22g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130780; x=1796735580;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M/GqzrnidV8m3ZSchdyQfuXxIxZxldiU7FZM0Sv5tO0=;
        b=f+9RCGRFrfzbldQUQc99u2dG33IPkg0aIvX8VbCwVdA0DgGP3CtX+pFqOZdqjxcsvy
         nyR7HYmBfeXi8+A60rDNorHWuxWV42vCIPbyfLmfD7IwA15hnSDzACQutWdQ9omkU6U6
         KlhILTEhLN9GgJl8cdgEGYRSFK45yuNIj/g97UVKGj8oXCP6ya/XUiRFS7KopLGVKweF
         BFsJxBrAa3LnFSFCKHMl8WrfwmM7xXQeWouDlAn/r+EbP56M+sewiPx5Xh4BlMMgNUQ2
         6YitsC87r9yn6zUvDkt6A8ASXvyhSDLre892zOTGLYk2hMW7H8Rjvpf3A/QbPCHMHzJX
         jf0A==
X-Forwarded-Encrypted: i=1; AL+hErGmpnZRGZ17CRvrpKE1wAq5G5QwzClj7UzIvvADhBvU8OpIrkowgI7SoSszbcEVN+fOj54nUAA6e3iy/w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+pbUPXC3mJZqT96BEBufvrALQNBCWaGT8sjRlXK6/GWy2jqxJP
	IO13y1cP6NmXpxEwzico1mZbv4INygvrFmLbeYRJfDRNGhLHU8BogNf3
X-Gm-Gg: AZFdTZfYFePVJWdDw3mDGzRWBm74AkWh2PwYC8daEnM0TyPKlB7XTGt7Sy4JFlgxncN
	BjiAzRRFkBrCcml7R8oHAszzkUHUbsPJ6SSgZRgxi3Qqi3So3G3rXd6wPz0Wimjf2Q5TFOg2Zgz
	4IJuorkSGm4NNvDARfnuHx7t4YKyBYzxuOMr1aLNljM5OkzLkjvxdSsRcw4OshlWwVn5H0yl37K
	QnMJGWD2dtuK89pJZw6ChV6apV/QJS+A+fEUb64+aydbC6kxM5GBk//IF9hCMLMlZG0pl/KgHfJ
	uxun8vgEPEPKsoGLE5r12yj+ka4F12VuwInuIl7QSoknE9yBb03IJFSDWvM/HzElXewyQhn6iu2
	CL57vNJPoSOxMlf5Sq7y07KdB9wTEmnb2LrS/InM4bRN78/x3T8JGZxV4Gno/T2JEJlY3tQUdj5
	kbeNfZXX2BCT4B8CtuQcuGAy6lM8HSVYB1bIH+CURYOjx0xrdd8YnqX/CIKSrNlAN1/YR4Np1YG
	d3jBXIshGAZZry/NQs6jikfQ9zuA+tbndhH9SxWG0NWWGv2v9uK49Clsbi/Rc8lqHh4Zc4NPZ+4
	wmQ+b56eITaCyE0vMV8H/k0dWZN9DpKommM7xbaOmXAdsWoP9Rz/QbJnmgYnCXGvGjTxJxFC55r
	c0HSJzcfQUJUMmLonLVQ=
X-Received: by 2002:a05:600c:828e:b0:4bb:7ad9:2f22 with SMTP id 5b1f17b1804b1-4bb887853e1mr684400375e9.0.1796130780210;
        Tue, 01 Dec 2026 05:13:00 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9846sm1173613915e9.11.2026.12.01.05.12.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:59 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Akhil R <akhilrajeev@nvidia.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	linux-crypto@vger.kernel.org (open list:CRYPTO API),
	linux-tegra@vger.kernel.org (open list:TEGRA ARCHITECTURE SUPPORT)
Subject: [PATCH v2] crypto: tegra - Fix dma_free_coherent() size in tegra_sha_do_init()
Date: Tue,  1 Dec 2026 14:09:29 +0100
Message-ID: <20261201130951.77541-2-fourier.thomas@gmail.com>
X-Mailer: git-send-email 2.53.0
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

tegra_sha_do_init() allocates residue.buf with rctx->blk_size bytes, but
when allocating intr_res fails it frees the buffer with
rctx->residue.size, which has just been set to 0. This could leave the
buffer DMA-mapped.

Free the residue buffer with rctx->blk_size.

Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
Fixes: ff4b7df0b511 ("crypto: tegra - Fix HASH intermediate result handling")
---
v1->v2:
  - Remove changes to eastwood driver that was erroneously included

 drivers/crypto/tegra/tegra-se-hash.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/tegra/tegra-se-hash.c b/drivers/crypto/tegra/tegra-se-hash.c
index 23d549801612..8a76df20eb95 100644
--- a/drivers/crypto/tegra/tegra-se-hash.c
+++ b/drivers/crypto/tegra/tegra-se-hash.c
@@ -387,7 +387,7 @@ static int tegra_sha_do_init(struct ahash_request *req)
 	return 0;
 
 intr_res_fail:
-	dma_free_coherent(se->dev, rctx->residue.size, rctx->residue.buf,
+	dma_free_coherent(se->dev, rctx->blk_size, rctx->residue.buf,
 			  rctx->residue.addr);
 resbuf_fail:
 	dma_free_coherent(se->dev, rctx->digest.size, rctx->digest.buf,
-- 
2.53.0

