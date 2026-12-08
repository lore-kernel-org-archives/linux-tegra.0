Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756833;
	b=j2sqlUUN1NvCqg+BsaBi3orWHIrxfgaI+oY5KrrN4vF7p2xa1hjTpq1fT48PrsIvZRJP
	 8r0HrJQ/iJwYJ0a/dSJFryu8yZQhOOQQRX6C/AD1Lf0i7FxEevHnW5EUdgk+hLU3AA4DX
	 Mx78KF/kscAIS1EkNJhYy7VZjJ4OVgO9ZUZCNxEeH+e0AIxYJ9XFX49UsfXHxCS2mx58n
	 TZKbBwhdeg2RFw3l0oM5tF713XlH3gaea8+oTuvVPdOqQsUBqeW8OT7stF/tOZd6mAYH1
	 EGv2pve7Otc3MgDNFxmOMlzN9MCdjbhTJNhcmtK61KrvH+bNc4OM1IvLnuSJ8TB7RWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XXRJcpTU9QjIzfFe4B7wSxdmLX/xKKkJafzMNhCePhM=;
	b=kughVBnDw4+FBBUjD8Uwcsduks1Qne3QacEKJmBNzIcMPx6zAu8fCmO7O3OvOFgBA7F7
	 9xFQ3AHkzNuJLyB4kSutFDUO2g67cw+hSY7jOx9jxnDWN7v36E2jhhfemZWySZiLOqSUb
	 MzZkVyoHn2kDvCqsNl5znF9+B3eKYZvd/U/pwYU0RJtvBaEUtfDjRqFshJqoi5H6XfewN
	 aIi+SMd5fJrZOTX0zQXRI107Gv/4+THchBQ0n2uWZLDAJhsL6CoBkivs0DVnzI18VHV+o
	 zeKQ+hTg6fQ9uN+7gcVzpKM2xJdeZi0tFylmmefxWXAPcNv57Go2Gbf3VjXdmlWGQ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzUMxIJN;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28FE6606A6A2
	for <linux-tegra@vger.kernel.org>; Tue,  8 Dec 2026 19:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28FE6606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzUMxIJN
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c54f99933e8so10773866b.0
        for <linux-tegra@vger.kernel.org>; Tue, 08 Dec 2026 11:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756831; x=1797361631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XXRJcpTU9QjIzfFe4B7wSxdmLX/xKKkJafzMNhCePhM=;
        b=ZzUMxIJN/WdW99rWn1tErmmQ60qyZsHA5TaIFjK3hivY/+LinObVOg0nXMNbX+8Gmk
         gGXXHS/XFFMm5gqFzCD0o6RmP18wq4gMxbE/+Z5hm8A30+aK/sOHiCkBKnKnVzywCTXd
         2a8PCRn7vrmdpedGLlPTMd16x+xQbfnIYuHcXiUgjTmvMFg1s8ipvsJZv8EJ7doHqOtS
         R8Z68cOOd5qG2EydapHGkzpG5fLJ9hC6Ayg9hyOpltZaQDF6To16Df6fA6rUhTrB6Vz4
         cIm10dT61LAzEr91n6gaF1f5RzOnQVZ1Cxe5AwhYxKmVMd4PqG8cxD8ncufdvA0USDTq
         icfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756831; x=1797361631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XXRJcpTU9QjIzfFe4B7wSxdmLX/xKKkJafzMNhCePhM=;
        b=dQNd0WwEprhtOgY88GprLjsBPEZT104SSyk/savKIezCQqjPITLL6X+PsPUEcyRfIm
         RT0011G0qkws9To3S+7G6Rc5zyWey9C85RSqNN5vRVhHtj3Mriw59Ah0rfGDszsUcAGM
         7G4sgC8V0zYamCH2sVsV1N4jkh3Gl0jJ6CP86pzhmHWkYX56kozD1tRtozGm7qSrMIjY
         TRBvqaMcS0Vswk1srPSaMzMHuB1JrrbTJ198LJfDa76agjY2iN+zujLjNq8dE/Ugpa4e
         PGxL16JM2fwJJfqAPCqwouQsevlbTkwknOWzt+ytL/ifipsd9NMWwDEeg50zEIE5929z
         r33w==
X-Forwarded-Encrypted: i=1; AL+hErG9kjAPzlNDpl8lfbvXer9TzoYgrxgKSLuWfNvk2ymM+Ol+ge7YfGTi0x1PNaNyBGDPMZcnFyToYENNWQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/vA05ohbxt/g3tSDE9iyro8hLy6/MlE+D4cBhu1unyDGOXLveM
	Eg3VuwFL5slpjPBq+vj+D7pzGZkf/QzfJLmWozcdVr6w0cL0uV/U+q8/
X-Gm-Gg: AZFdTZdPEz7FxN1w1TRGRGWwt1mGwZXApwxC0NSbwWO5d1SX4vKS9/3Jfjkggbnigtw
	eAn52mEAIV0SApMEhMuvnQ1oYa4HfUAMEc0E9C+1YECxl4rMoED4TIs1V7W3ra5HeXCShRktfex
	GBI76/+DlevZyYz7P+zgxGq35Lt80R1ZMtIwR8m2JDoiTfQ95tEs/PZZ+ma9p2olzLLkr5241BI
	FUlPMNaCwNeYTAtOhTu7rf5kANmsuvqX/hmjnybNmYkTBCLsCb7xZHnjeW4m4eSugmXkAOHGK9n
	hWB8g0lQWFZeZ2G7/vCAnyuVstT19ia+ykgkPX0jJ4GWQ08+KOB95A0LajlFRBZrYt8+pfTg8yi
	/dN3znJLCD9MIIZs408RhNxjQD/dVGln4baZucLxi+q8cDQScvFLB2RYwbGERmNUGVgLIaWMWsb
	tVeKYx0NZnmObotPemjkamR8QgsobCTn22elUBBvS27B/tg18B87y6t+iwIEuJnNUgWajbOAHEW
	Den0vO81OcK2tbMZJ1c9vQvU0ntzDOldAqGdWRoEeeLzWjJabEm49rf6JQWx3p9WRn9NbiRodGA
	4wC1SdCUtCSSEsriIVFuUn6nEgz+VWGSIbv1AXUpQcP7Lm6j7BlMstYvYjmGfFjn8cKHaOOizC0
	cN+X1IF6xYL6gjZa2GzLFOgSBmH84Ddk=
X-Received: by 2002:a17:907:1b22:b0:c52:701c:eab3 with SMTP id a640c23a62f3a-c55962b1852mr45142066b.43.1796756831424;
        Tue, 08 Dec 2026 11:07:11 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:10 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH v3 02/16] media: tegra-video: vi: Drop controls consolidation into VI device
Date: Tue,  8 Dec 2026 21:06:31 +0200
Message-ID: <20261208190645.69219-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208190645.69219-1-clamor95@gmail.com>
References: <20261208190645.69219-1-clamor95@gmail.com>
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

Like any video-centric video input pipeline, Tegra VI combines all
controls from linked devices into a /dev/video*. This behavior is no
longer desired, since it causes conflicts when controls are duplicated and
does not allow including controls from auxiliary devices such as a VCM or
flash LEDs. Remove consolidation of all devices in the pipe into the VI
device.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 24 ++-----------------
 1 file changed, 2 insertions(+), 22 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index fa6114f4b9c8b..71921931457be 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -960,9 +960,6 @@ static int tegra_channel_setup_ctrl_handler(struct tegra_vi_channel *chan)
 		return chan->ctrl_handler.error;
 	}
 #else
-	struct v4l2_subdev *subdev;
-	struct v4l2_ctrl *hflip, *vflip;
-
 	/* custom control */
 	v4l2_ctrl_new_custom(&chan->ctrl_handler, &syncpt_timeout_ctrl, NULL);
 	if (chan->ctrl_handler.error) {
@@ -973,27 +970,10 @@ static int tegra_channel_setup_ctrl_handler(struct tegra_vi_channel *chan)
 		return chan->ctrl_handler.error;
 	}
 
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	if (!subdev)
-		return -ENODEV;
-
-	ret = v4l2_ctrl_add_handler(&chan->ctrl_handler, subdev->ctrl_handler,
-				    NULL, true);
-	if (ret < 0) {
-		dev_err(chan->vi->dev,
-			"failed to add subdev %s ctrl handler: %d\n",
-			subdev->name, ret);
-		v4l2_ctrl_handler_free(&chan->ctrl_handler);
-		return ret;
-	}
-
-	hflip = v4l2_ctrl_find(subdev->ctrl_handler, V4L2_CID_HFLIP);
-	if (chan->vi->soc->has_h_v_flip && !hflip)
+	if (chan->vi->soc->has_h_v_flip) {
 		v4l2_ctrl_new_std(&chan->ctrl_handler, &vi_ctrl_ops, V4L2_CID_HFLIP, 0, 1, 1, 0);
-
-	vflip = v4l2_ctrl_find(subdev->ctrl_handler, V4L2_CID_VFLIP);
-	if (chan->vi->soc->has_h_v_flip && !vflip)
 		v4l2_ctrl_new_std(&chan->ctrl_handler, &vi_ctrl_ops, V4L2_CID_VFLIP, 0, 1, 1, 0);
+	}
 #endif
 
 	/* setup the controls */
-- 
2.53.0

