Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995809;
	b=M4rGUV66X29QB5EHxdN1z1IKtQTD9FVvE88xHWfmWm1u07NvY0v6Nkv7SZHm3fzHlQYd
	 GbgDyzNSkjlK6dQW1Cf4xnNK7ZPxuuuyKNPz9OqQZtAbePB53kCg/fpkysYJpKDw9/kxY
	 zJmLCHyMMruCKVCAdwOUGXpqzNqc/rOdiLnSbLX24LnWL8pRE5tSNSynwMsh6HmdS8rys
	 T9a/3MfD/PiueMV8gXhZQgIVW7m4dWcIDGw+LXZSDHMlqRh3FypQ+Wny++ZDoug5gCk7h
	 V5ArMPN437Y3mKDI1CcLoLVVSSgED/VCQfRjerbEMT+vl36emXzqQUypMrXnFlVmZ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lHPsbO4XmFXcVhTcAPbvKuXACoTwFjA3KeGsAbTVIl4=;
	b=LEdCxcDaWH38R1eYL9RDnw/buNxJcx+8gPiqPS83Tkb7HDtzM86tX09TFfdgCf3Ipznl
	 dTQNpt+vbv1eW/SjejHerKqvKv/R8hH7ztRquBI94BQEvJ1oqh+uQMJerEXLwK7+2GPsU
	 rT9+pdycXveosdmQ5u+MtMoa6JhNLiOe548t7ZxKDqS/+nefVMfLD6m1BgGto9F3N3Wk6
	 poUY/g9QIXFeVwuWUlIDKDjlGCJQAL4dnX7ZKbyT7x6WRKsGZ63T5PuWetff5XLq7Gnil
	 IZkntCb1vvlh21mY765N1KCk1SYvjkPnJrjyZL92sI3ULHG449kyjBOGIojjt3SMapw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZsbnzrXA;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC05606A31D
	for <linux-tegra@vger.kernel.org>; Fri, 11 Dec 2026 13:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BC05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZsbnzrXA
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so739350f8f.1
        for <linux-tegra@vger.kernel.org>; Fri, 11 Dec 2026 05:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796995807; x=1797600607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lHPsbO4XmFXcVhTcAPbvKuXACoTwFjA3KeGsAbTVIl4=;
        b=ZsbnzrXAMh+qT6mDI38DHsvBatuBcY5bM6VWmQz2krJm0MLxqzpXwN69EtQuj9GHz0
         K7DrlOuZ9sL8j6myuoObZ5DHd6hI0Pq713LmtID8WvwC/osbVyhB8BuBd7nQE4J+mbSW
         F1kHjMWpBev97W0XAyciZnIcUvt5NVq9sJQZ99eLhCkKONqaipUD68Vq7RrKefmKHEbG
         gbtqmSgYMt0pGSEFweIMaqfusY11wzQGT2L5kPBOXeJOR0JKi8c+gFYe/bUCSvAFJ2b/
         0rskn6gSGQnXqgt8242I2icqiHl0tJOxfjIlhuRHhA4ksRZzIHAJBBDM75oBBEJGLh7f
         SL9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995807; x=1797600607;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lHPsbO4XmFXcVhTcAPbvKuXACoTwFjA3KeGsAbTVIl4=;
        b=fhGD396AKG0Lo60pSjiXyAsCX9fENVPgAR62TDD5oqfO1P+uSKtHn04hmDNeiTqGQw
         qKq8ovFUMjMHoE14uZqP5KxbaiwMuWB+w63RyoUtsi4dGec3El4m4mpbUPM3JvMQ/5XL
         lgfiUUv+fd6RnbdZ4QDu3XAYQ/Iplv30/IGI5sd1fgbtV0ji2RPttYVSvN64HnhQ1Bco
         ToQ0t9R64SStI8O6ydCXSLNkWHBay/+DYjzhliQmDCQCqe6am2lvt7o21QBsBcY3fiWI
         yWA4JXbRpqMwDLeosH/0OVIfBDC7knLkHXr7Dj4PjBBSTSOiRuyBZlPt6S7EySB00kAN
         53XQ==
X-Forwarded-Encrypted: i=1; AL+hErFOpLK4zJupUkrOu2ztUhszR1zk4YWkQmwftQt8i4qEaNvno88FLkl6JUikH3YbDurvAzcOjvtR0LkKdA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHFLmYsd9EBlw0T1wEyRd7ixao3xjY3Mg8OAc27TuMgV6dP89pU
	b0eJZorAPGIY6le0Z8zakchCHozRH2ni17KvLTUxN/tiVL/yVgEcRtn7AeG4OwiL
X-Gm-Gg: AZFdTZcznmVnCxhYW855KOmR00Y6wV+js2z8xvWdg++7/xWVrRGbHlPa530tMtc4c11
	uDpTBaKwLMIwezXD8dnXELLr7h7+7tA29nu6NHUycUcAHmAljCCz/WJ31flP2XvcybD3oCb3eEF
	tcOgtBA7FL4ztqTknEd8W5NN2Xa31DFAEj8Y+rTmH6MkAHebZJXjKscb82wn4UE9O9qQyyYEu1S
	+7z5gJ8CYmVqoastqboVfCKBjNbIn6AbDAYqfgkZa/CgIzLSbHkalEAccvxlYeeQfnZ/3byk2yO
	OfZZz6J5w2+qDmCWVM1PNv3g1tq6K0oWX4hA/Rr8mpgPKFbEN5V1zCBGNB0jmsiHes88kMdCDpD
	5d+NdXrfH24ydq9bg8UyHGP6BrIhIiXmAai6KhBxf+jSoyY/qNlyM6LctXfBR6oZDFbPTyw12kK
	1lKH7FvGnnHFzBt+DD0ILJ6nyScrW3rE+QumGCdHe+BZvT+8rci5qcxGczA5WUN5YiXftV2SrdM
	vroYQ0iqsc4ImYBOEKB1sb3xTXLK2tyAmVWt1Hd3j9tZTrbKZ38y1StDNycZWENeAlr2zBjVtl8
	KDhXi1uyB8iLmHuXbnFm2r/tpA6duNa1/0Wvbw89SHNu+bjh+5wM/yuagSw=
X-Received: by 2002:a05:6000:607:b0:4a6:ed6f:7a6d with SMTP id ffacd0b85a97d-4e33e3b679emr4657828f8f.28.1796995807080;
        Fri, 11 Dec 2026 05:30:07 -0800 (PST)
Received: from macbook-m1-fed.lan ([159.147.128.1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1d99sm5677940f8f.11.2026.12.11.05.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:30:06 -0800 (PST)
From: =?UTF-8?q?Manuel=20Jes=C3=BAs=20Romero=20Mateos?= <manu4.2012@gmail.com>
To: Thierry Reding <thierry.reding@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: Jonathan Hunter <jonathanh@nvidia.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	linux-tegra@vger.kernel.org,
	=?UTF-8?q?Manuel=20Jes=C3=BAs=20Romero=20Mateos?= <manu4.2012@gmail.com>
Subject: [PATCH] drm/tegra: Use the imported dma-buf's reservation object
Date: Fri, 11 Dec 2026 14:29:39 +0100
Message-ID: <20261211132939.190237-1-manu4.2012@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tegra_bo_import() creates the GEM object with drm_gem_object_init(),
which gives it a private reservation object, and never replaces it.
drm_gem_prime_import_dev() does replace it for the drivers that go
through it (obj->resv = dma_buf->resv), but Tegra DRM has its own import
path and skips that step.

The private reservation object of an imported buffer is always empty, so
the fences that the exporting device attaches to the dma-buf are
invisible to the plane: tegra_plane_prepare_fb() calls
drm_gem_plane_helper_prepare_fb(), which asks obj->resv for the write
fences, finds none, and the atomic commit does not wait for anything.
The flip is applied at the next vblank even if the exporter is still
writing the buffer.

This shows up when a buffer rendered by another DRM device is scanned
out by Tegra DRM, as on Tegra X1, where nouveau (GM20B) renders and
tegra-drm drives the display. With a Wayland compositor (labwc/wlroots
on Mesa NVK + zink) rendering a linear XRGB8888 buffer on nouveau, a
band of tearing is visible whenever the compositor's GPU job takes
longer than the time left before the vblank.

Tracing dma_fence, drm_vblank and gpu_scheduler events for 4 seconds on
a 60 Hz panel, with nouveau adding its job fences with
DMA_RESV_USAGE_WRITE (as upstream does), and the compositor's job
(about 10 ms of GPU time) depending on a client's job:

                      flips applied before     dma_fence_wait_start
                      their GPU job ended      events
  without this patch  66 of 77 (85%)           0
  with this patch      0 of 77 (0%)            79

Without the patch the flips were up to 33 ms early. With it, every flip
waits for the compositor's job and the tearing is gone.

Sharing the dma-buf's reservation object is safe: bo->dma_buf holds a
reference to the dma-buf for as long as the GEM object lives, and
drm_gem_object_release() only finalizes the embedded reservation object.

Fixes: 2e8d8749f6f9 ("drm/tegra: Support DMA API for display controllers")
Signed-off-by: Manuel Jesús Romero Mateos <manu4.2012@gmail.com>
---
Notes for the maintainers (not part of the commit message):

 - Tested on a Nintendo Switch Lite (Tegra X1, T210B01) with a v7.4-rc6
   based tree (Linux-NX) that carries the board's device tree and the
   nouveau support for the Tegra GPU. The patch only touches tegra-drm
   and does not depend on those; I have not tried other Tegra SoCs.

 - The fence-wait counts above come from the dma_fence_wait_start
   tracepoint; the early flips come from matching each
   drm_vblank_event_delivered with the gpu_scheduler job of the
   compositor that was queued before it.

 - I looked for other users of the reservation object of an imported
   object in drivers/gpu/drm/tegra and found none that this would
   change: the only other match of "resv" there is
   iommu_get_resv_regions() in drm.c, which is unrelated.

 drivers/gpu/drm/tegra/gem.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/tegra/gem.c b/drivers/gpu/drm/tegra/gem.c
index e6aa6dae4ec8..563d4e9ca615 100644
--- a/drivers/gpu/drm/tegra/gem.c
+++ b/drivers/gpu/drm/tegra/gem.c
@@ -495,6 +495,9 @@ static struct tegra_bo *tegra_bo_import(struct drm_device *drm,
 	get_dma_buf(buf);
 	bo->dma_buf = buf;
 
+	/* Share the exporter's fences, or plane fences never see its GPU jobs. */
+	bo->gem.resv = buf->resv;
+
 	return bo;
 
 detach:
-- 
2.56.1

