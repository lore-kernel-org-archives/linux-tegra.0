Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004897;
	b=FbLrCSPanAGcRyOwK4Y8jcbhctQ4Z/VoGJvK8wHZmT25H4gCLPE5SmaWHRnRmW5XeTgP
	 6sH2PyToRxftRWOLBTgmpszuj20c3x/PZrK3yf0VG+isRZrBUJnHjBz5vXLAz1xLTzyZw
	 Bx87VjLJ/MFCMvc1OMu5HCp2pFZpOF9vqUlJU9v70uxaj9HFkrNI42wT7iYmlsHdOTnt2
	 PdTif6w6v5Llo+MgqSPjaMoaEL9fFayifQY9e5UgH+HmMEaE9ABempB8/ZlcbeiPuro97
	 0aTr0jKTU+pSJ9pOk68RzFaziWLXgFE1HVdOcd3KHzKNHz/7/5HDDZRpJ9nWQv7/Ijg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004897;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EX7GBMj1gmDUtrE3rISrtCWMNeIyA9ZYmUr/ElcJiJ8=;
	b=ohqRx9C8V018Yjs9yWYg1i6S0FAuX3Hz0sc37TEFAVFjfaKmbryZqtaiVet4xqZVmveJ
	 Rf8xwVHZksGnjurB63TksUFau0L7vcIW6laa8OyCde0BhQRHup4wTgEQ9UMDEnJ/CaG0g
	 3Jj2Z3nNXW2hOIUTncBAjkERpN2TZruaZHfsFGtLS55a8G0wKWjoT6uqTdVn1g6RpEjCh
	 FuHuAoKjiSTIlaEM+icWb8vuQKhfGifgj5zlTnHLNnCbnL6ld1WHbPlneiNQUVEjGOve+
	 Ndi7ZzUM4vHe5JbQmcyjDiuITXNpmvoQ+8PBuP6MZKJkKkEfF99tVc7X9K3BrlC2xBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=eGjdVi12;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48227606A31D;
	Mon, 30 Nov 2026 02:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48227606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=eGjdVi12
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=eGjdVi12hC+n/6D8/acqJpuMvY+pu6VsgWcotWFB7XSeGSGJoJzzB83HUZGtGfu8HyflCGytu40q9
	 PL+hlzwRmjoAJEXXjtwnR4G5m25Zi6XGc0/k99FvQhmnbk5TenUpvsn0GWhiEOwfAC/Mi0XlTXQHCd
	 NTwg97j3oFrGChB8=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b0cdc1cdd7-158d5;
	Mon, 30 Nov 2026 10:14:52 +0800 (CST)
X-RM-TRANSID:2ee46b0cdc1cdd7-158d5
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from Z04181456177947 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b0cdc19993-6a363;
	Mon, 30 Nov 2026 10:14:52 +0800 (CST)
X-RM-TRANSID:2ee36b0cdc19993-6a363
From: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-phy@lists.infradead.org,
	Thierry Reding <thierry.reding@gmail.com>,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Subject: [PATCH v2] phy: tegra: xusb: fix OF node leak on lane probe failure
Date: Mon, 30 Nov 2026 10:14:48 +0800
Message-ID: <20261130021449.537-1-zhaofeng2@cmss.chinamobile.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261109074711.1751-1-zhaofeng2@cmss.chinamobile.com>
References: <20261109074711.1751-1-zhaofeng2@cmss.chinamobile.com>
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

From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>

tegra_xusb_pad_register() obtains a reference to each lane node via
tegra_xusb_pad_find_phy_node().  On success the reference is
transferred into the lane (lane->np), and the disabled-lane and
phy_create() failure paths drop it, but the pad->ops->probe()
failure path (e.g. tegra_xusb_lane_parse_dt() rejecting the
"nvidia,function" property) jumps to remove without dropping it,
leaking one node reference per failed lane.

Drop the reference on that path, mirroring the phy_create() failure
path right above.

Fixes: 53d2a715c240 ("phy: Add Tegra XUSB pad controller support")
Signed-off-by: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
v2: drop the stable tag per Manivannan Sadhasivam (not a critical
    fix to backport); no functional change.

Verified against current upstream master.  Not runtime-tested (no
Tegra hardware).

 drivers/phy/tegra/xusb.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/tegra/xusb.c b/drivers/phy/tegra/xusb.c
--- a/drivers/phy/tegra/xusb.c
+++ b/drivers/phy/tegra/xusb.c
@@ -234,6 +234,7 @@ int tegra_xusb_pad_register(struct tegra_xusb_pad *pad,
 
 		lane = pad->ops->probe(pad, np, i);
 		if (IS_ERR(lane)) {
 			phy_destroy(pad->lanes[i]);
+			of_node_put(np);
 			err = PTR_ERR(lane);
 			goto remove;


