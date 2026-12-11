Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990785;
	b=KI/oZArdqQV0RColEQTvE/0bhQuAFM34Fk53xwMHX3wWkLDIIuaBJUwQrpLA7BV7Wd7N
	 sCecfqxCPyXjEABz5cj5yeBa6KeomEO7tlnygGkvOEzmn+tptY0kiv71mA/fDnqEtbjfn
	 4436AceNeErly/eY3ZYYPs630bTIOwe1CX6FRdvgUoiowSXbnbP92k5sDT6sv6Bde1F/X
	 xtoP0G4OCKh1Iscp5OQ5ZzmPUvEyMs5+yKFBUFE9at2O2T3aPSssKmGqgsmTpE2YTpe+j
	 ncM6hKnwZrx9xm9tARnzUXpCavYfN3JQNV2JsX3IH/j/uP+OGRmqCc6NZkEUErE3gug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F6CD2XmiFYQ0YK0BiadRCOkPXsr+s1McUSb/TBbDYbE=;
	b=iskGplzczM+RI17lj5i2szsB56G7wp479T+S88H93ujNJN07pIKUVIdvYGIbkrexdMAD
	 brTSEAgco78pkgHzhNm5yWweewpRylQL7wZCiM2C0sDsF9qRWMtzVMsiqREp8hugcI/bG
	 Bi90BF0+1D/DzWwTvohXdatf69+ZEC1tMDvWYxtCXaQC/CUjUh2R+HFHSxClo42Wqvgu7
	 DjowbRMIK2SAbrHZFkpx7NkoBxAKPVQWbwkeXEW3dOqjhvc21bf6fX79TFiGyHTdl/E3M
	 i+KNV+4eSUHZi6g4qQSwc9J3Rtr1XXXS0dMBJ/dHfFlN0oJcNf28r1E/AIX324IrUcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CT9UHcFf;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A41606A31A
	for <linux-tegra@vger.kernel.org>; Fri, 11 Dec 2026 12:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80A41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CT9UHcFf
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so693840a12.1
        for <linux-tegra@vger.kernel.org>; Fri, 11 Dec 2026 04:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990784; x=1797595584; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F6CD2XmiFYQ0YK0BiadRCOkPXsr+s1McUSb/TBbDYbE=;
        b=CT9UHcFfJuj4KGlFqMzWk6885XrkQmBFEJLlrO6RXmuLzFr7gibJX+VqB7JFGXsNEO
         JpOX1FDOVC/wj5KV/VAaTQdObwonQ6y3fNVzYuIIuEk2cvAUdkx5mYryGvlPrQ4iyPkd
         e95EFb4bqA++kBO/NmrSQW9W+agogOU6EIt6It3pl2GO2x8+xMcUIRllytg7BgXolVEu
         sfGT/NFNcCra6CuFxAk6PFacut26ZZ6/CLt0Gs6444FwTzJHl4zYGhnoqTbF82I3AEZD
         oGjRlIHCl68a+F63cwdHh2RZglJ9R439mGtKn9Hx8v02ND3a7TAYg8IYrt7iQC8kBFDu
         wkhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990784; x=1797595584;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F6CD2XmiFYQ0YK0BiadRCOkPXsr+s1McUSb/TBbDYbE=;
        b=PM3SMcGExSQhEgU11hUVXhTcR+ArgUSY3RqT8ay9Iiv0v+p/R7jugnVAVohI8GYslP
         fdrjLqi9wVlm4WIRs40NpEg9At0kRxuXoN0RK+oe1XemakxrUHtixzuul8dGcVPn4JnE
         ol5XNTVEGXNum/HCbgyoxwypibxUI7A+Od/S3+Iy25YssiGZtg8vvoWrnXPACsB0QOWa
         LnN8YDLfJ5yk6lWDa23xUFULX3VPl38frDx5xXuymsxKlSjd2jC9+MvbqraEZ2z2I/AN
         1M1suAkv9kPyMIwTfhUrn8TYU6ueRdz3MbKq52m6IDMX6vcvyiaMYoMwN9MxW9wkcb/F
         p1Zw==
X-Forwarded-Encrypted: i=1; AL+hErEaGINVf0sMePHjmK9JZiR7r6uS/2CFaugEwhN5L5augi+yWJcwdmBxQQ4WlP2lDvjpRlDLcW3s+iQa9w==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4xpFJXI+668+wGQBuGUuydaul/lcvoyc7X1qc+UJ9N04jOR/n
	/13SrV8X5bjUe5xvCUm8/1o6mp3C7KaEORUrI87lfsDrvUCXeGB48NTe
X-Gm-Gg: AZFdTZepOG/GxwFAVpMVd50e1vQIbMQPOMYqdztVr2cxtXg2PCv+bk+euv2AcqlqHUV
	6FW98qpUwsaySFnBcEtsL/RlH3+gdkLWvYZQwjS2o0NDrV2tKDWy0KnCgcRGzLd0JyeDIM+t2z8
	ujrNYVoTfdF11FjdMPOHLUYhsNZ2NV3ENtPLKf5Kcsyz2f2/DZ+t6OwHqECRcwCr62k+fDJ3h2l
	+jaySul9CfVG2xMI+8G/JRHpFxrkIzqTGUXk9SEh65g0raTjGf+XfOCWPjzX2SJ7vr5uDzpfWpv
	n9JA4MjfrMdvuqL6d1WsHVc5QJT9bck0vLz46gkdMJNum+T7Gg2WmuXF5CR5POiZesZrKkTtYZO
	RL2Jz14vf1QniCbZ6bYRec/UhWqgOppBEI1Pp2atvUAmKCHRygX27e6kRI8RqP1WjrrDzunG7Gz
	POXwqA8J+iYZMQ+s+srJs18OU84uCMXNQ1VR8Qbdd5bhrCt1AbUN6CmlyIXLVfWWiPqAobRk+yh
	GfhhY9mI8qwVK3HDbc6pYCOvZ88H/ec4AjjZFGR9tDowai0iNsGj9eEXLW00mIObedu2ZEWyxRM
	0AN83LkkA+AX/8J+PQfkfNsa248B9898yhCIbJMwB5emqmzgJJsJF2uRSfscWGm4qHM9FOD4Ygw
	wObKLAGEsGw==
X-Received: by 2002:a05:6402:cd8d:20b0:6c0:88bd:86a3 with SMTP id 4fb4d7f45d1cf-6c16d74bdf6mr1137587a12.38.1796990783635;
        Fri, 11 Dec 2026 04:06:23 -0800 (PST)
Received: from xeon ([188.163.112.48])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16046a9d3sm634140a12.15.2026.12.11.04.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:06:22 -0800 (PST)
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
Subject: [PATCH v1 2/2] staging: media: tegra-video: vi: Reject HFLIP/VFLIP changes while queue is busy
Date: Fri, 11 Dec 2026 14:05:48 +0200
Message-ID: <20261211120548.152463-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211120548.152463-1-clamor95@gmail.com>
References: <20261211120548.152463-1-clamor95@gmail.com>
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

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/staging/media/tegra-video/vi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/staging/media/tegra-video/vi.c b/drivers/staging/media/tegra-video/vi.c
index 12b61ef5b071c..125be87deb7ba 100644
--- a/drivers/staging/media/tegra-video/vi.c
+++ b/drivers/staging/media/tegra-video/vi.c
@@ -916,9 +916,13 @@ static int vi_s_ctrl(struct v4l2_ctrl *ctrl)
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

