Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117901;
	b=iBr9WDexAqBPR9bGHAPWHtBerGM3K0S37/FgxHs49+KM0E9Cg0m6fZDuLKXRldN/wuMq
	 sURJVcYQ7aRi+BvFiSzKgM/sQVgGNJ5wtEx0BVjaebmPQrQHVWobPRY27sL8+kkapISod
	 e/AJoDPVYfLdy9QazHcRmo0mCwAM6zZlCUCNCJS51aoSEk1GcnWJ1h3rCUsbcjWl08PKu
	 oFd0rSbV9Rkfu/U//F+Z0KJ1Pzp7+56UuFc1Hf6WfCRagRnPmPPDLBbdvly2kVJ+7dLBG
	 Nw70ziV5+ajZ4ebT4/mchIAur+FOSe42OFMxYXvWENkAcp9m87ZDl59Db7gpcj0o5rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kT9nOOm7Kg+mvcWR0KskuEnANgvnAPqFoBA4K0kuUXE=;
	b=eJ/59G3i7vxRAzjkgdkQ1YMj0l156EPcVmaxJQTeUYivbGXS03OggjDvNZQWa2nUxEES
	 Tb/A28gLO1ZXBB63cTicifzjspQUx8p9KVnBEa5oi6M1y8ayeRag9Ip8rGb5vEu4DHw57
	 jvdzEHFNLuyrxEQ8txhkp3EQfVGskuqnvdQz7ST7V2WelcLLL8I5/zQS10n9hipyfpRrP
	 B149EFW0BjCMwN/s7s7LRZr1dm78hBw2dbkOcsu0+odyYZ1j+8yg3PIj4XJ0mEsjs0T+o
	 3qFxM+dQSbUGwyA8ESI9JTbluwPcYmE2FvDnj+sk26k86KqlWYFnO8xIBDKBgosUHhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqMNZcRb;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61966606A32E
	for <linux-tegra@vger.kernel.org>; Tue,  1 Dec 2026 09:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61966606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqMNZcRb
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-49d611f6938so466114f8f.3
        for <linux-tegra@vger.kernel.org>; Tue, 01 Dec 2026 01:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117900; x=1796722700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kT9nOOm7Kg+mvcWR0KskuEnANgvnAPqFoBA4K0kuUXE=;
        b=kqMNZcRbBuDZJfFrP1AGfIQesYNQlZzvRQzZhvQeoSIBLrYQcK9RzWBPsWOUZiQ2i9
         uC6UFK1DWsmySYxOFGhRdjRuEfjGEK1212Mb9Mpal1s1MmWXJNYq9k3SzzJq7suWPNCx
         n7uAiyX0Ruz6Bi5i48GNEvN819FwCtqGGbfBWaflqG7ieJHmOM5cwvJLjvLzJbOZojns
         FC7U/49Et7C7a5yKvv7PnFRUqiqcc0n27K1ec1H7db6KVwxT0ZNQXwl4SiBFf41z4m5+
         nxJODF4nwkKe8wtV/x06WxeZ9O+KJkeybAPI0dLNUokYa9/drx64NabInx6QuF+1alpD
         nsow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117900; x=1796722700;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kT9nOOm7Kg+mvcWR0KskuEnANgvnAPqFoBA4K0kuUXE=;
        b=jtm7bQ0hBriOcSHnefyWTeYhARe9xIFmRj6abcYnR4WKxWRK1IUrLvJFjHiPheQBSK
         fn4GaFodPzm3de5WVkIAHcGsfTqeOrkQqjrN5zI0HI2GnB1yqhqQjQoeFpAIMW4YpqPh
         ebIPgmKiiSVGNHJo1ZDqZiLN6MO236E6+ziJ/odjIMTuprBSCaJv7YjexvkKQqroPwNB
         +lTG4ZFb5qVcGjbGo92biyNUEsCX09TdcQWRfEuEZrHEyRdW5hnU1nR4UIDU0CrcBTfs
         A6YfIcD8DVPhnRtasnqaxDB8s5x6JkiAHVU1Q4+sgxOB2P8fqX691MQtKPM9JCBtYOM4
         CoDA==
X-Forwarded-Encrypted: i=1; AL+hErG0Gfm5KE2bOIfm/jqFb1AolOGYck5Z/xs8AHvgKwg3nXyXo0P5KTSsykmtB/wHktCNS172gvm3eLDGSA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+tybk8ogPkVlmv1tAzxGs9YDx1OFcjflKXvEfo4KB+6nG9jGJO
	ffhWB7SbSnON2UupPyMdn+3HyBXujZ5mWL26uyirY9UncxMTpjAqKVwH
X-Gm-Gg: AZFdTZcmtAb+e5EqOmtHS+o1fXJTQaucDMdClrpmozLUMUUv5GkPoHl514O7DKXo1sL
	w8ZPMDTOpXTuzudkM7sgslJvNHTHTKpO2NVYrsxUB93ntFb7RsxuIN0EueOjnBhi0tS8yUe6K8F
	rmwOQXhzzRaO5myVYIV+81Ag1Wt9l/4AB70DpJ2Kj8s4DJm+D8UbZx5Fg2+o/Wo33Vmm7otLL9l
	rNt7+DDFIktZlsVRNuLz9LlE2iXRV5tSPropoWO4RAH1JEU+8foe+wOHHJ529uc52f5PvjEextA
	7hNSF8zvoY0zQxi4I0VkVX9OHcGTIEIR3cY/adMsTh18jT5ueWbZAkOe0NzHOdwUAS/g5SWHHe5
	kJKbozobblvzmLYIRSsyof0BEApl+uoJP/3rWG05kz122pUxmC+xW0PAvF2r5LqFx0g0f8QKu8w
	odbLY43Cw9aienJ3c33GPTba/+fPnKex2eFLg//uGZSusn5V7UpeeCUhk15YlQP5iw7vsimPxyJ
	/ixbbGpB1MvqIlJggcn3Gl3q1cJcVcS2eiwfsPyhe3k9Nf9YG8HaGTS1UT/3XsaTxW8mm5oLfZa
	QzHCfdXtWm2Id8eVMZlAaJXvkziCPjUp4fN9ngBzJS8fVSwNSHodcqsEtv87lDF5MNXpyD7jYue
	Ehc7G5xv8pEf5s9SNfTI=
X-Received: by 2002:a5d:5e01:0:b0:4a8:eed3:770 with SMTP id ffacd0b85a97d-4abb47b25eemr75845024f8f.4.1796117899553;
        Tue, 01 Dec 2026 01:38:19 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm71768869f8f.58.2026.12.01.01.38.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:38:19 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Akhil R <akhilrajeev@nvidia.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Dave Penkler <dpenkler@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Dominik=20Karol=20Pi=C4=85tkowski?= <dominik.karol.piatkowski@protonmail.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-crypto@vger.kernel.org (open list:CRYPTO API),
	linux-tegra@vger.kernel.org (open list:TEGRA ARCHITECTURE SUPPORT),
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] crypto: tegra - Fix dma_free_coherent() size in tegra_sha_do_init()
Date: Tue,  1 Dec 2026 10:37:08 +0100
Message-ID: <20261201093717.7521-2-fourier.thomas@gmail.com>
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
 drivers/crypto/tegra/tegra-se-hash.c | 2 +-
 drivers/gpib/eastwood/fluke_gpib.c   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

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
diff --git a/drivers/gpib/eastwood/fluke_gpib.c b/drivers/gpib/eastwood/fluke_gpib.c
index 1363f0a1f570..f08a8229aa99 100644
--- a/drivers/gpib/eastwood/fluke_gpib.c
+++ b/drivers/gpib/eastwood/fluke_gpib.c
@@ -585,7 +585,7 @@ static int fluke_dma_read(struct gpib_board *board, u8 *buffer,
 					      DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
 	if (!tx_desc) {
 		dev_err(board->gpib_dev, "failed to allocate dma transmit descriptor\n");
-		dma_unmap_single(NULL, bus_address, length, DMA_FROM_DEVICE);
+		dma_unmap_single(board->dev, bus_address, length, DMA_FROM_DEVICE);
 		return -EIO;
 	}
 	tx_desc->callback = fluke_dma_callback;
-- 
2.53.0

