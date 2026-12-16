Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413516;
	b=rKwkMO+jWyz4ubdYeITBtz88puSOq8Kl2BODPvQnO9KWywrN0HoXkZFTtV9klY8owK5s
	 dL4+91+2vuJ244ljysVvyUhwkMPqcdIO8CPZa4KETk84q95K/xOOoQ21y55aM+BYEJGBQ
	 REb7hUUgoWGx7JQVAqFnlkxxLGZdW2eqvdLHbgX+D1IRP+Qhq3frTx0n2Iuu0xY6ztOCS
	 SEc16wR1aRiQ3uLkECTowlgdw7x+koYA1fFor4rC08DxP6ucGvE72SNKE7jhDx+7Wl8fs
	 sHxCd7Oj94YQaEaY0UoixbsJvjXbuX82twqGp8aC4RE1HI95r6xcH4E1LsvLKedw3rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vHImcLyYXuzGT7B6XS8HKLQ+64q7rx+5JUdPKhhBxpE=;
	b=EHWJd3Fpu1tkxzu3lUeLGETZVOplrIYEsYmwTse/GM1lxqUi7jmc979nPD7GZ3ltnCyS
	 CCh2gsLvvx6ALfjvLsMqk4dQt16rX+vQRSeAHxqGDryEN7mpTfhSXqDvbE0zD4oOhbJkj
	 qxmmWlCcVDA8fE9V9nyZsaRSSaXfMMACsGHPbK4soWY3WdQ7f4yTSuvkLHUjk6z2wViF8
	 pG+uIfVtkvznE9RAVVEvIk2ovwamPF58heO7e6/EgpOOpeXs9i/vq4GScojeOPqNqtSi9
	 DEpA1pdtNZHdlESwsJh16Muoi3Anym467KMEVcXNdmBzWcR2hbVcKgLiSb2znrIxM+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s92Ce8Tl;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BDAE606A329
	for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 09:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BDAE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s92Ce8Tl
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so286977566b.1
        for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 01:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413515; x=1798018315; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vHImcLyYXuzGT7B6XS8HKLQ+64q7rx+5JUdPKhhBxpE=;
        b=s92Ce8Tl79Z817Zn/pCR3zbk0vO2n1rOAU6N1weey5RAtd0rk7wZ4LkfP4lWmIJ6Ft
         J/lLlQ5ERiAemNjswtmnz5xHxjZERrcp3eZamf99SKUqiYG7BbI5GuG9+sA1XEkWhdAN
         tOlMIcVm6+FcyPpMaYF09mFWGnKQ+CLKVM+ZciWW+2e3ra7aN9UwWpzqkyjB8BucK1Lk
         PP+Fwi9SRi6hGSHPfEYRqHDkD6PsIMb7oP1v/bM6CpliBkesTzrYwLvCzl7xS4v93Mjw
         0WELpRJrkVs5bufu+0Fs/fhqMz9bu5A1YP7YISFOW9noZ/d1WNypHRdvU2m1mtMUJtx9
         8BdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413515; x=1798018315;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vHImcLyYXuzGT7B6XS8HKLQ+64q7rx+5JUdPKhhBxpE=;
        b=Fp4Sovx9d2Hb9c2TH3BPJdubIf2dIkCWUlnmVjj6fQoLpSi9TWX3fOQNyvGlifDx9m
         i7pWYFba8QjnG2+Gor4e9snLpV1IUWeXh+9jKbMq5Enr33NgVGIGLdjoONCqyo6RooMB
         HyZopj0o2o0z6GX38uWQwlAjfJ0n2m32iEuCIRQnmGwnJIlft2PhHrfrbQShgbgLB3PR
         IjnpZkJCocvUAI3Qux+SJBrflLY7ikjpMCDoGjJ9YyVahRqavM1+bBw5unznrCxNykDP
         zOZWstlJdlit/t/y4M0KbUso9BULptFeZOou6kD54SQweZDsT/l7XuPBidi/JT8138Wy
         in9g==
X-Forwarded-Encrypted: i=1; AL+hErF3w3DHu+0o4RJPHfcqIq0wgTIJ8lsD8pgkH8Enrf+8Xl6Ng+xnbX4IaG5K5GnCCZpXYjb+aX8hrpMG2w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFygT9XT6620GvdZ/LofJ1Vp3VCzJQmI9A9f/joNnXJc8ZosL5Z
	sFR6fvJZ+Lv8y/Q8n5NCbtZwMptRmZiTlKP494y+ZTjcEhuykAIlPGEm
X-Gm-Gg: AZFdTZc0yKzeuN5e/Vhs5XGAwIZ5lne7a+8lvVBC+LahIaKh8gzWGqtVLAq3JlwUabD
	1bI2GuXMBVzNdNks4TwpKO3i0+s28PhCnZQJ/rDLABPBK5I9CMaFLeLgQxxsuxMVRhowlzRcrgu
	YNIc5rW0O/9SSDeEA5CuTw7ORKwsnnj7PuBGiOKqwmoH3xZFI+iHpCge15DQ8hn8OMmEaIETNpj
	RgEeXxJZ/HSKIBeeiLWPcOvYfYSzMMgLbwDnnvIZg2AFagswN4RNdRuP+O6asjaIe2m8d1lryxA
	0I1nM3aXfZmpz5TkB6EZtODSZvRi3IVi6eGcmdy/7q/ji61OoWma/MUowqcNAvZoA20s9aWDRHQ
	WXiPLH+KGy/yynH93nJSQoXUKM9upG5fsbci7N6IclVs3dC0+D4PdBZfVT45KwYuDqbZjOy5Wy2
	+NujsDYXy6kInUY+SdHvWWcePWaru5WZc+2ST871Vz+ygyEWKhDLjvXnORpWBUczdmW79fq9WlN
	qle1/CyqKNLiI0XXAdrQfRovAJ6lPNzip4ixi+C7j7Ex4H+fv78l+rF4ktbb5aCHCe2I+jo9xHT
	r05LZ/ARhUxLL14r9FPj5Py999t1EZpAOH5+G1nahXGh68t7URgzb1CX6CUSD68wXobFymOEwle
	UyQD36H5bEgXrNvVffiU3sIKKZqG1cqw=
X-Received: by 2002:a17:907:9281:b0:c55:f4e3:8485 with SMTP id a640c23a62f3a-c566e4400f8mr169263966b.24.1797413514299;
        Wed, 16 Dec 2026 01:31:54 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm63761366b.12.2026.12.16.01.31.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:31:53 -0800 (PST)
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
Subject: [PATCH v2 1/3] staging: media: tegra-video: vi: Run channel_queue_setup() when *nplanes is non-zero
Date: Wed, 16 Dec 2026 11:31:31 +0200
Message-ID: <20261216093133.148097-2-clamor95@gmail.com>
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

In tegra_channel_queue_setup(), when *nplanes is non-zero (such as during
VIDIOC_CREATE_BUFS), the function validates sizes[0] against
chan->format.sizeimage and returns early before invoking
chan->vi->ops->channel_queue_setup(chan).

Skipping channel_queue_setup() leaves SoC-specific queue state such as
start_offset and chroma plane offsets uninitialized or stale for newly
added buffers.

Call chan->vi->ops->channel_queue_setup(chan) on the *nplanes != 0 path
once buffer size validation succeeds.

Fixes: b4e2572267a1 ("staging: media: tegra-video: add hooks for planar YUV and H/V flip")
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/staging/media/tegra-video/vi.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/media/tegra-video/vi.c b/drivers/staging/media/tegra-video/vi.c
index fa6114f4b9c8b..7bf17ed5a91a1 100644
--- a/drivers/staging/media/tegra-video/vi.c
+++ b/drivers/staging/media/tegra-video/vi.c
@@ -112,8 +112,16 @@ static int tegra_channel_queue_setup(struct vb2_queue *vq,
 {
 	struct tegra_vi_channel *chan = vb2_get_drv_priv(vq);
 
-	if (*nplanes)
-		return sizes[0] < chan->format.sizeimage ? -EINVAL : 0;
+	if (*nplanes) {
+		if (sizes[0] < chan->format.sizeimage)
+			return -EINVAL;
+
+		if (chan->vi->ops->channel_queue_setup &&
+		    !vb2_is_streaming(vq))
+			chan->vi->ops->channel_queue_setup(chan);
+
+		return 0;
+	}
 
 	*nplanes = 1;
 	sizes[0] = chan->format.sizeimage;
-- 
2.53.0

