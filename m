Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630703;
	b=35yRvWipaFw9fGvUtIPYH3rmoBXiAUyMylbBTlZqA91rqmUiFNXcV38F0scb2P9e1WKh
	 cbYm2zXFFJivsc/14B/8xvPMa+IbKijEfy/CRqCsnd+6dB8NOPmdYZVk8t09HLQNZaD2E
	 dhnPFLTMpFKS5VAmdCZUV3nTSUGxocqcIP2xixNBgMHycxITkkb5rn+Qx4zwhmRi22tyb
	 764PJ4Pjpd59TMqON5bvf2sOpWjZhQNYI4GIKqyORYEsfn1hdB9IfORQ7enl8RjAb1IPT
	 r7QXlnw2T7eBDxzfp2hDjcXBFjPocTC6KF2cbt3l3o+hUhvVTOEeMQ3gBH7XEYolsvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6XbikBANM1rkdNR8BVNHxneLKrQmYoXzLhDBAfkFXU8=;
	b=g4gUYR1Vj8WadY+HL+6waAfkutdFGCQAk0znJfGTmBRkpCya9rUPi/mu1zIlTRLQCdN+
	 AS4N7UBaEigdeHIOpms8bwHhVSjsEmBhT3fURkbUVeHJb1XEKCOlKANxEwItFvljl8Snc
	 PEpuq7/rMDDv8C1NoJjCOTqBUzATHWkppyUFrGQG7nlR2p0P07snk6vmg0ZiJ6tr5jFte
	 Q/aDwvO8ivyKGbOpGRZ5b05hnkw+6UmSLtSMb/Cllw7aVU6uOjrVFGa/hC39efFldwMSt
	 ceLV09WRWqztN876dqO5QUe8/dHzXI4HkLmorcGRAfDUvinIxLJUZdSpLsK3Ho0Y5Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x1Exnj3h;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF37D606A32D
	for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 21:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF37D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x1Exnj3h
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c930481f2cso3509238a12.0
        for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 13:51:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797630701; x=1798235501; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6XbikBANM1rkdNR8BVNHxneLKrQmYoXzLhDBAfkFXU8=;
        b=x1Exnj3h0DaGnAushXMHZCSxC+uukzVyrh6O+o6Y/L165/+is/trsTZlCYVpkHNKMb
         ojKDGGUggZgww3wf+2DxR5q9RSyswxw76wKbg8o+GWR0ql+hTcnaHmNC4hvrA5HskWDX
         dwpFRI9tJ5iNHCswFZzKWgeqJ2C40GdijAyku82ex8Ncd903fNP/iZ6IkEMX8Y+ydOTu
         Ngg06ydn9l62IN4t9/ThVyYVtx7onLK3faenM2kdvDJP6DONlKZacNwY3nyvwI+C3Qcl
         sXoeKNvVx5P5KIqlsaUPiFHrBDSUOjRvQ3v7X8HQ6bqHgF9cNZUjR8Zo2peQ9CDssE9h
         6+Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630701; x=1798235501;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6XbikBANM1rkdNR8BVNHxneLKrQmYoXzLhDBAfkFXU8=;
        b=D0sdqFpVE6WO+qhI54bAC7K8umlRQM7L8aSFatn0PmUETbCLGiRlzpJHzNcBmx92sD
         cyPFmZlhI3Ks39MSCsJ2LdQ4NTTk6OqY5sN+KpPzlhu2Sdb2p0/S+qYTQW3E6BC2szUF
         mBbhPSDdZioS3Dm2x/ZWpFoCQqMQVfIH6Hq5pKnSxDZCgZXhNUPeV1cS3QTn/rW5WvMl
         Vc3EiAgpQaArGuuu2gT2fX6MAYzRymHx3MLldA+xCmz8DfFPsjvGLevB8tCf9lwSEMkw
         c3973tb81Im5GGGnw2FOV18ZjFRkSgmq25uOrqA1wNgjps6IiM/GlZV6g6PNwmBwv0uo
         zDJQ==
X-Forwarded-Encrypted: i=1; AL+hErHKs2AuvVLwjZBjt5mWccf0TIreafJeMkZDzFHshpr3KT1fVkdQyMh/3VP65AaTdozlxlBGp+dPIWa5kw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGIayCqA/IeQ6ssAvYZjx9N8VPxN5lIhjzB/ETv7QH2iHNWxkBf
	iboHOPqRF2D4Zc+eRabEc1FqJEanBsG2mgVUqdaQBUm8EZhgux+EZ8RvZzj9/uAKz7I=
X-Gm-Gg: AZFdTZelQt1FLL7YoMahdHLq649k2n592DfUN0/mTg0/1n9kvw543/B0Q7M1/UE7u6+
	CwoQiRYFdJENyvnd965fmGqVq/jDnExnOMjbGkfCrJDNR2x3OnlrZ1UsN5q92lb6gxb4uxJ0Z7K
	KbyW/H2m4yqZlDfEoI4txpFXtzANL2c31deq38Qlbgp9ar5xlUuX69wJuTYx9S4iww1sQZiGlGt
	6YbcBR7lmGigOWrPdGwnOBemOx4bkeXFrDvvrE7eFSGzN+k6kCCAY9LSrncqd6xD7UZN1PQFdz/
	tTHebQFxOdCTYh8/lUxTUjSxYEQnk+oHFyiASHsed1CPv6Kw3Gar4917LJSlqVo42cpllzIcg+9
	c+1qyOTtSidZAI6tldc0O5a8SZfn8tSWgAseRPpJG7JM6AJsvAWqJ8uTdkczj57GjwsBQhwmaWx
	hfvLoKL7dRUP6NoV5Gc43CY7j2SNMVR2e4B96t3fMzT74vKrt3ilGOlHN1rV94ZuyehGindAR7+
	On3xytb9kSHelfd1N0dAn4NugbW6jCiX1jTfSqP2M6PVYS2k7rXv68uiYA+tk7hqWEuP1ifb6Bx
	dsssBUaecIVqDY2Bq6J0X0RJ83VH93lwc45o7jX+YaViS1nVrlqKNecW58MbXXAcjDxkKJHw5sh
	53VqAmTlleMsOp14HO1HOoChH3RP/Ox3CkKawTEy6Eldsy399eIcELh6afAr1lEzuiCAwZKLk22
	pw+nU08X5idA79X3KyunEDwIEn9dmoghax7Q==
X-Received: by 2002:a05:6402:c70c:20b0:6b6:4dcd:967e with SMTP id 4fb4d7f45d1cf-6cb345d7894mr3106021a12.20.1797630700942;
        Fri, 18 Dec 2026 13:51:40 -0800 (PST)
Received: from MacBookPro.lan ([2a10:3781:41a3:0:1d35:2350:642b:1849])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c971a5955fsm3177344a12.27.2026.12.18.13.51.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:51:39 -0800 (PST)
From: Jan van der Lugt <janlugt@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Lyude Paul <lyude.paul@maintainer.cc>,
	nouveau@lists.freedesktop.org
Cc: Ben Skeggs <bskeggs@nvidia.com>,
	Dave Airlie <airlied@redhat.com>,
	David Airlie <airlied@gmail.com>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thierry Reding <thierry.reding@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Timur Tabi <ttabi@nvidia.com>,
	dri-devel@lists.freedesktop.org,
	linux-tegra@vger.kernel.org,
	Jan van der Lugt <janlugt@gmail.com>
Subject: [PATCH 4/4] drm/nouveau: add job_timeout_ms module parameter
Date: Fri, 18 Dec 2026 22:50:27 +0100
Message-ID: <20261218215027.21486-5-janlugt@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261218215027.21486-1-janlugt@gmail.com>
References: <20261218215027.21486-1-janlugt@gmail.com>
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

The DRM scheduler timeout for nouveau jobs is fixed at 10 seconds.
Compute jobs can legitimately take longer than that, especially on
small GPUs such as Tegra's; when they do, the job is treated as hung
and the channel is killed.

Add a job_timeout_ms module parameter so the timeout can be raised. The
default stays at 10 seconds.

Tested on a Jetson TX2 (Tegra186, GP10B) with NVK: llama.cpp prompt
processing hit the 10 second timeout ("job timeout, channel killed",
followed by a device lost error); with job_timeout_ms=120000 it
completes.

The cause was found and this patch and commit message were written with
the help of an AI coding assistant; the testing above was done on real
hardware.

Signed-off-by: Jan van der Lugt <janlugt@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_sched.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_sched.c b/drivers/gpu/drm/nouveau/nouveau_sched.c
index 680ddffefca1..7bc9267dc5ad 100644
--- a/drivers/gpu/drm/nouveau/nouveau_sched.c
+++ b/drivers/gpu/drm/nouveau/nouveau_sched.c
@@ -14,6 +14,10 @@
 
 #define NOUVEAU_SCHED_JOB_TIMEOUT_MS		10000
 
+static unsigned int nouveau_job_timeout_ms = NOUVEAU_SCHED_JOB_TIMEOUT_MS;
+MODULE_PARM_DESC(job_timeout_ms, "GPU job timeout in ms (default 10000)");
+module_param_named(job_timeout_ms, nouveau_job_timeout_ms, uint, 0444);
+
 /* Starts at 0, since the DRM scheduler interprets those parameters as (initial)
  * index to the run-queue array.
  */
@@ -411,7 +415,7 @@ nouveau_sched_init(struct nouveau_sched *sched, struct nouveau_drm *drm,
 		.ops = &nouveau_sched_ops,
 		.num_rqs = DRM_SCHED_PRIORITY_COUNT,
 		.credit_limit = credit_limit,
-		.timeout = msecs_to_jiffies(NOUVEAU_SCHED_JOB_TIMEOUT_MS),
+		.timeout = msecs_to_jiffies(nouveau_job_timeout_ms),
 		.name = "nouveau_sched",
 		.dev = drm->dev->dev
 	};
-- 
2.50.1 (Apple Git-155)

