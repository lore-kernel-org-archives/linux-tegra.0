Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413519;
	b=p2GhbijQTFDuHv8lv35yhLnqv2t4kInVSTOV2lqd4Eiw+JsG/q1lNvfxxfjCEHFBHVk9
	 MB45H+uLhxHKy3NWV/CYwdaVkHeI5AzXIgDa+nIz/T8sgw4h3xE7hGWMv8JlcIO8meML5
	 hmDJ8NasNfgFj43FL7XpQzYHPfg5nbucD+D7LD/t7DVPkUIGQQbR9Q/eFuN3GdvjuX0Ur
	 sQ2IHCv+TXgq4jfXz4jnijAw6HvcnxIMQRf36A6LWqM0ntOJrWGS07rmyJfbQZ7lg7997
	 BrVqV/7NG8eY90iJbv103QtrgWyxkXSYuURDIoNI+QTKXjQwyI314aEv2O8GDClv5wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nNb59jGja0SoDPdIQIhbeTD+8uwtJccuwbuxNxP+7GY=;
	b=z2gbaBn+jvyVkdmrdGgLuxAmGGtavg4+6tDKwcSGN4xKGRf7P2Vs5H/p0TXW90v3NAFM
	 MfZ6XbqBSg5FlqIz0BtqHxCUyqb0mNIR+CgPQKjoYJG1MjMTUMFsYoZ4KDpqbhGhTLrtK
	 nebjYqjx5tKrBOY82ASpolHJtF9Yf6qxuvmz0YYv7KSrTPZ6x4t/+kejS7/BEVq5b6eMD
	 R5Y/VoS6TURffgh7UH56e7pT/4dF5sIMojg6f1YWbXoSWpmFl83YPrQhxXl7TLX74wf2u
	 TcfVvmgcnaDdwI+DpFo7qs7uT/xkMhjrFJfHAPLYZLkEY94PQ5MqpEAcaIzIh2TQ7dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GT5d1lzO;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA3A1606A329
	for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 09:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA3A1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GT5d1lzO
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c567aacc198so56176466b.3
        for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 01:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413517; x=1798018317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nNb59jGja0SoDPdIQIhbeTD+8uwtJccuwbuxNxP+7GY=;
        b=GT5d1lzOMvQyk/Uz2NfSBlQ+GTMtcU3l0UqMUILdE/Cx3fP7bPZAXPJ1E9OjgQlWlb
         4noQkLmTZbLa2mMuYUEL4v2IJkCfIB/uKu//dqwwDBP08N/TYddG56BKVtzfrR65v0Qw
         Tda4tAHRt2OjkaGpHf/q6pZ5wCA4K7TrDesazaAuNjBTOPqusY/lWqYjp4sZy44F3rWa
         oBQ9WmMcOe+6EkCKmhm6i0P5bTtWdGjAd7j+bRzPlQDurQjTieUU9u0U/REjcFpX/n9s
         Lx2NtgJqiXm/txa0fcM3gK4799u6Tq2hrT1TRFXBiq6KAA3IzR1/HFApWJBBB+Agqory
         QukA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413517; x=1798018317;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nNb59jGja0SoDPdIQIhbeTD+8uwtJccuwbuxNxP+7GY=;
        b=fWxvBb2WiApptNaWXEG8CdZUFDS0S44UeGhUbjrxa6w70QVzrULkwGQJiwgBTMC114
         J4+noRw2pg+Jm9ZVU4dYXZHqGnDU793AOBbVenNb++wW6Df8h4N75f6qN4BByuUu5UQf
         Z+OC1Ig4UbnDib0LNhlbc0qQS51ljCGmdI/l6TrzWKdgvF4oJNtHLDvTWftCtkHESgrg
         Rm2iSOr3FXJVgMUUhwg89P63vTF6ESsPTCbWE8Vv5d4T+jOCjxGU31HEmeLOJlf2cvMc
         ylY6EnZX0n0NXAdFYlYyOq34FslmhhTZ/KHo9W0uuKOCiKp4NAXmYvjvV7iPGDl99EMt
         Ay+Q==
X-Forwarded-Encrypted: i=1; AL+hErEyUsrjOofSMCJXv1+aQefepqCHDRxxZXLKB0i+uT/5s02HOUEzI5XSAa9f+Ps6xYKZNsaPMpG3B4+ZHQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHWSL/cpsKx98hK0gkN/cgxLJ1O8hkVPesDAlhAwXbKkgk60LY+
	bEXx8Ud6ymdy/xCJJVb42rbiFxsS+xhWuh32ZJoTsMLGh/uu4WWmCf0a
X-Gm-Gg: AZFdTZczry23rFhJwu7XZWZv02eHeJ4pGgo7P6bSbaFgE9OLX1NcdruSxZ5JLV74qFQ
	5KKSt0bQZqp+l4Usp3lw2LoeBdrAQnpLBN5ZmZ/mCYDaCGgZexPnkl45KDOyy5/IIr/waEq0wu1
	QDqX+dc9kpvF4HepVzaB5HwYS/JKUxqRAyTSvlVIRnzcH0JZTXq2xB9NOWHB3GkE5GW682Y22DZ
	NgJ6oWS6PoJp0hq4zTDl3SSgF/lOKc2b5uz7pJatcepvPNwwieDhYPsSuk0P5JKhPChpUWSv5Ju
	oKYfkb41J/BBeh4IVzbFoxgkl6a/sL5ovS5ibMqOeHccFoDYWkhwHyX7dDm4Dsa+LwRonTYwULp
	O+ybKqh1VWTUoNvKsKfb7Xg642HryWazE2FLIlj6W5tzRE1tKkuI5kJYsXANOWjvDRmorIsQunm
	EwNCzZuw+veQrk8gJN4gz6ZueBpZOIuIr8IXL6A0ROxF6SWIJNaJWCSyEIyGSwyNd7U3E01+INi
	kWyJMAGx6mbazyo4Uv7IIT347Rx6drMaXmlR7TJZUCWTcJwU0+YhUAu2tpPmcRx7nQyZ1Z6OAqO
	au0ePPphbZheHA/dyj55PCTKhvrtZT08/BQ71nJFaGtXRGAFmcOwsqKkMwrbwU/rqCmtxIVBzmU
	eWvQzjWFDCTUeaWf86OCYY9CtrNGV9vE=
X-Received: by 2002:a17:907:86aa:b0:c51:37ec:380f with SMTP id a640c23a62f3a-c566e0417a3mr186881866b.0.1797413516902;
        Wed, 16 Dec 2026 01:31:56 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm63761366b.12.2026.12.16.01.31.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:31:56 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Hao-Qun Huang <alvinhuang0603@gmail.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-tegra@vger.kernel.org
Subject: [PATCH v2 3/3] staging: media: tegra-video: vi: Reject HFLIP/VFLIP changes while queue is busy
Date: Wed, 16 Dec 2026 11:31:33 +0200
Message-ID: <20261216093133.148097-4-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216093133.148097-1-clamor95@gmail.com>
References: <20261216093133.148097-1-clamor95@gmail.com>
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

In vi_s_ctrl(), V4L2_CID_HFLIP and V4L2_CID_VFLIP update chan->hflip and
chan->vflip unconditionally without checking whether the vb2 queue is
already busy.

On Tegra20 and Tegra30, buffer start offsets and U/V plane offsets are
derived from the active flip configuration during queue setup. If
userspace allocates buffers with flipping disabled (start_offset = 0) and
subsequently enables horizontal or vertical flip before starting
streaming, the VI/CSI hardware programs reverse DMA scan direction while
buffer DMA addresses still point to the base offset, causing the VI engine
to write backward outside the allocated buffer.

Return -EBUSY from vi_s_ctrl() when V4L2_CID_HFLIP or V4L2_CID_VFLIP is
modified while vb2_is_busy(&chan->queue) is true.

Fixes: eeb036ab9ca9 ("staging: media: tegra-video: add H/V flip controls")
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/staging/media/tegra-video/vi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/staging/media/tegra-video/vi.c b/drivers/staging/media/tegra-video/vi.c
index d6dd6830e493f..7e091dd421202 100644
--- a/drivers/staging/media/tegra-video/vi.c
+++ b/drivers/staging/media/tegra-video/vi.c
@@ -917,9 +917,13 @@ static int vi_s_ctrl(struct v4l2_ctrl *ctrl)
 		chan->syncpt_timeout_retry = ctrl->val;
 		break;
 	case V4L2_CID_HFLIP:
+		if (vb2_is_busy(&chan->queue))
+			return -EBUSY;
 		chan->hflip = ctrl->val;
 		break;
 	case V4L2_CID_VFLIP:
+		if (vb2_is_busy(&chan->queue))
+			return -EBUSY;
 		chan->vflip = ctrl->val;
 		break;
 	default:
-- 
2.53.0

