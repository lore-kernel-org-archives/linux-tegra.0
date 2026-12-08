Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742493;
	b=dD0+KzYyd2pS3rq1VpnbIdvfSqfRT47VLKJCdmGSfnmvtjSyjd/WyB7enHWx17BZKrZJ
	 L9ti1cwyPBOT297q6AhanIMxoHLOLU8lhBAPJblU0xxR3/y9Y8EbDqRr/o7k+UW9Q5qaG
	 8qEI2En/8XwGfUaxRZjVQyFG6LDU8TraqU50xODrUFc61ViFjgqu5KK95uzqokq7+eoMS
	 V/sI9/NWQbjV73mD3GPTxgSzGQHLo+XR4d/hZJsl4rsucsAPBFqqW4l6xbN25XFGzuU/S
	 bUMoVOkAa+3IsY/Rgv+SkTg8Oy9Z5uw9R7pA3H0wiy5Ps4aHbMbaNY0TK6ERmhLLplw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742493;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=D6C2xaBxJzT8WR1SXV9Rhp+nJyaZ+MJSv5ayDvhfK9A=;
	b=kJ2YwxKF+UydDq5RxnLHfwJDMiWpIpOI9UnFY9zXyxNldIaZlPkgDKXeo6nMh2iM/3oA
	 psgB0oXGpCWokkQ3Q+om9q/Fej75oQI0q7xDAqTc97cPfMMLqoSktP/0IXVmrTY3G6Se8
	 WDS51bdMn+8uPI41uH9X4S+McaO3oOVoUkhO1JiNEJrt0o/Jh4STNsefXKvIVEK1FbwpG
	 yRJVRcAdRL78YtHfY3aU9AqFBPQJxTiPM+FjBmrvdr6oJIur1AQI0kkS8Ec/3ZsokznEW
	 EiP8/aO7FdFVXvobNUQCVfa37DDmigHzQb+yOOuA0szGqPGALO2Y5jmfppF1/7Jv6dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kgQHTcz+;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F191606A31D;
	Tue,  8 Dec 2026 15:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F191606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kgQHTcz+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=D6
	C2xaBxJzT8WR1SXV9Rhp+nJyaZ+MJSv5ayDvhfK9A=; b=kgQHTcz+lZLVfIrdCp
	KEgfQfRK3Ljq1pTEfIl4cvHlzBXsJ3PQn4Ih88LWzUeAw1MB46YItx+see7sDlKP
	2I8lhrGNj4UCeGE41Ndxg2UM9UhD0zqf2nRPwvnJCvsOnq0jE3YzhNr90z19uWqF
	KSNUhGF6Sx12bX6VhKMMJmIjs=
Received: from asif-Lenovo-Legion-Y7000-1060.taile08325.ts.net (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3nyVFHRhrpvQnNQ--.6279S2;
	Tue, 08 Dec 2026 23:07:50 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: ldewangan@nvidia.com,
	vkoul@kernel.org,
	Frank.Li@kernel.org,
	thierry.reding@kernel.org,
	rgumasta@nvidia.com,
	pkunapuli@nvidia.com,
	akhilrajeev@nvidia.com
Cc: dmaengine@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH] dmaengine: tegra186: Reserve cyclic DMA slave ID after descriptor allocation
Date: Tue,  8 Dec 2026 23:07:36 +0800
Message-Id: <20261208150736.1068614-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3nyVFHRhrpvQnNQ--.6279S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZFW7WrWDWF4xAry7JF1rCrg_yoW8XFyrpF
	ZxJ347u34FvF1xA3Z8G3W7ZF15Wa1fKrW29ayfZwnI9rs8ZrySyr18KFy8KFs8JFZYyF1f
	Za1Dta43Z3WUXFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0ziMGQfUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7Qc52GsYHUcRoQAA3S

The cyclic DMA preparation path reserves a slave ID before validating
the request and allocating the descriptor. Any of those failures leaves
the ID reserved and prevents another preparation using it.

Reserve the ID after allocation succeeds and free the descriptor if the
reservation fails.

Found it by self-developed static analysis tool and compile-test passed.

Fixes: ee17028009d4 ("dmaengine: tegra: Add tegra gpcdma driver")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/dma/tegra186-gpc-dma.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/tegra186-gpc-dma.c b/drivers/dma/tegra186-gpc-dma.c
index ec12b7288b43..a90f3ffce69f 100644
--- a/drivers/dma/tegra186-gpc-dma.c
+++ b/drivers/dma/tegra186-gpc-dma.c
@@ -1156,10 +1156,6 @@ tegra_dma_prep_dma_cyclic(struct dma_chan *dc, dma_addr_t buf_addr, size_t buf_l
 		return NULL;
 	}
 
-	ret = tegra_dma_sid_reserve(tdc, direction);
-	if (ret)
-		return NULL;
-
 	/*
 	 * We only support cycle transfer when buf_len is multiple of
 	 * period_len.
@@ -1223,6 +1219,12 @@ tegra_dma_prep_dma_cyclic(struct dma_chan *dc, dma_addr_t buf_addr, size_t buf_l
 	dma_desc->sg_count = period_count;
 	sg_req = dma_desc->sg_req;
 
+	ret = tegra_dma_sid_reserve(tdc, direction);
+	if (ret) {
+		kfree(dma_desc);
+		return NULL;
+	}
+
 	/* Split transfer equal to period size */
 	for (i = 0; i < period_count; i++) {
 		mmio_seq |= get_burst_size(tdc, burst_size, slave_bw, len);
-- 
2.25.1

