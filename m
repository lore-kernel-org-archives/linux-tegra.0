Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614890;
	b=0AI+Mb/JoSOA77XxIvlW1rLjV2rSTUJES4FXGYDSo6YHySSVehUy0XA4FN8gUtR1noXF
	 yBB/fA+P8lDsS6isXYakPs4ppcmuh+YzPmp0DR0x3cDYkvTGdD6kck9JKNFA/4cxwyoTs
	 EmV1423cvxDxpjclGjkEVa4uAS2uxxCUTypDhgC7d4LNE3YdxuaPBUOJ45HqGvWArMytp
	 GsTKPPf03JlwMBq4jApW/oB6JTm+n44bA8JFejy8qbIU5xJZWFSjoJacy1cPUPLXyXjuR
	 qBygWmaWPDzf9akuwZSiFQBvJBWnAty6dD2pObk9XIZPpuzk32DmxnV8U2IX1GCXmlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614890;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UxM/zxXRka05WyI647kAHuZzt6tc4EuOIC6r70IquFs=;
	b=QRY5R3rdNSZX3IiFyhAIgfkl6+Gl2hO4rGyCb0iu2aD93eJPglgf4lau3bc5v6OgYm47
	 ovUQfcv91ou1zE6F8WyVyK2se7cBw04n9a4N9+CFYwI04Ma8r78IYjm0OTx1PqJmDXR3+
	 mSH1GdthC8WPjBABEGZH2CgvSDVLdhi5YjnT0qBCIk5rP8oeB/Ymn/StslppIsgWpKKfh
	 PnInCeJrTFNvdIymc372YHzejTQ00cjTyw0RhylIXeOUp3iq1XhOxZxWe7jhBhh3t9W58
	 0rBzTlk5+mWkJVO5C7odLMGpKZke0RFuXuWlEwmP6bq4jqWVZ5Ytdu10RcAmXTvwo8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=IRZIkz9H;
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41CB7606A322;
	Mon,  7 Dec 2026 03:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41CB7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=IRZIkz9H
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796614886; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=UxM/zxXRka05WyI647kAHuZzt6tc4EuOIC6r70IquFs=;
	b=IRZIkz9HhfYilLsoBwwvUtwXfn21VbaIPGtqeSM/G/DLyKttRodI2iI+RWtghFNLwiGeRviIcKZbNpKzcWzJEuzSsdwVLNTLzpkeKGBakCc8ssNigfkMFJYI2NZ7HM66CyTQO1wCP332e7XpJvgyol4uKaIemNhcmZ9eB3ak9Ig=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R251e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XGNBvDr_1796614877;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGNBvDr_1796614877 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 11:41:25 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Thierry Reding <thierry.reding@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	linux-kernel@vger.kernel.org,
	linux-tegra@vger.kernel.org
Subject: Re: [PATCH] mailbox: tegra-hsp: Reuse doorbell slots after failed startup
Date: Mon,  7 Dec 2026 11:41:15 +0800
Message-ID: <20261207034115.112177-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179660154274.311732.3134534204212476542.b4-reply@b4>
References: <20261203083330.3300442-2-jiangtianfeng@linux.alibaba.com> <20261203092937.3428647-1-jiangtianfeng@linux.alibaba.com> <179660154274.311732.3134534204212476542.b4-reply@b4> <CABb+yY3Te19tZhMdpSU3zgDotw8NMcyC0n1wPEM+Mr5ouHMq7g@mail.gmail.com>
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

Thierry, Jassi,

You are both right, and I have reworked it.

Thierry, on the base: the patch was a follow-up to my own
20261203083330.3300442-2, which has not been accepted. I did not state
that, so of course it does not apply standalone. My mistake.

Jassi, the chan->txdone_method assignment is removed. That is core
state; __mbox_bind_client() already sets it to ACK before calling
ops->startup() when cl->knows_txdone.

Thierry, I have moved the cleanup into tegra_hsp_doorbell_startup() on
its error returns, as you suggested, and tegra_hsp_db_xlate() is left
alone. That also drops the dependency on my earlier patch.

One thing to flag, since it changes what has to be cleaned: the state
is not only left behind on a failed startup. chan->con_priv and
db->channel.chan are assigned in tegra_hsp_db_xlate() and are never
cleared anywhere in the driver. tegra_hsp_doorbell_shutdown() does not
clear them either, and the core's mbox_clean_and_put_channel() only
clears chan->cl, chan->active_req and chan->txdone_method. So a
doorbell channel is consumed permanently even after a normal
mbox_free_channel(): the next tegra_hsp_db_xlate() sees a non-NULL
con_priv and skips that slot.

The rework therefore clears both fields under hsp->lock in
tegra_hsp_doorbell_startup() on every error return and in
tegra_hsp_doorbell_shutdown(). Clearing con_priv is what makes a slot
reusable; clearing db->channel.chan stops the doorbell IRQ path from
handing a stale channel to mbox_chan_received_data() after the client
has gone.

Verified against mainline: applies cleanly, tegra-hsp.o builds with
W=1 without warnings, checkpatch reports 0 errors and 0 warnings, and
a full ARM64 Image builds with 0 warnings and 0 errors.

Not run: actual Tegra hardware, a failed-startup reproduction, and
doorbell interrupt behaviour after a free. I have no way to exercise
those here.

Jiangtian
