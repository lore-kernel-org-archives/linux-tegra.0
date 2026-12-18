Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630697;
	b=wMA0Tks4oEMMlj1OftgTksqGJKw8TWNsQxQLh24MARrkSQrRrZ6bjEm+rDaeVekhdq0X
	 w0cntQ2t0hoFN7FZ061rusx7CLOmfF5HVvj/OjjlNwH3xlV5rmwrBr5yMZqKDj4I2F8GH
	 eI1OCcmXjoU8qEi9ZSoa2ZAfLYEd7MZz6CRU7c/Qrv+JraZMroLidZqhJdPdT7zbX3YVb
	 M+2UoTjfCoTN2QN5nUWEsCz2OGurTb+0HqymjUg7IKVN/plBrje8fF5DfE7mhR1aC04wt
	 hO4uk+/fmrpH2Lr3BKLwzY8NozeF21jTTuK+flB0KpIM4T/xDUlkhXvgnKtNrCEy+3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CrtgwD70VqHhhRKOdqbzykgF0Lew/LzK8BbJg3weaLo=;
	b=w06uPPi7A+xBiq8VktwYzaO3JvScvPc4YLhSkrAGbkw/hSFAcmsc4+b8DhgpObe2TG3u
	 sssDXKX6MaNmhT8LnjEGuflNfwpW9PjNW9RTPKAEFlTDk3jLW21XwVcLn9rk53JFa6fB9
	 K4MY7dUN6OR8NO3+vhNApx/fImSduliNviadLyVN9UMZkbrFGzHSOL5sB0xN1dg3oQ3xV
	 Wgz8kKhZOixk2dYaSKuMHOERieO4rGhSV8eR+94vGb/zzjWRc1W3PKrUz6dz719JxJOEz
	 d3z+Jm4fX7HoFIo79F4XekOvM0OLabGA6wbTIgBVgDEgRZj2bIUf8EucXk16/4wLzXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nts5Yr16;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE2A606A32D
	for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 21:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FE2A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nts5Yr16
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c94d1ef71fso2411804a12.2
        for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 13:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797630695; x=1798235495; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CrtgwD70VqHhhRKOdqbzykgF0Lew/LzK8BbJg3weaLo=;
        b=nts5Yr16lf7Cfum/vTaKb17wnSXGhooX0lOkrkjjuJjZt+ba2ZEnjZqYiukKVFVn3D
         WxqtSQXyf+p+yBwHNSfSjX67EDqmpxPz1X9lbwKp+AlyJjQ3sT8DqoXUFRgUY0BJNCAB
         F2vfEcrqTGQrYVe1cW42SyrZsWw1J2Lwgcl6qjWmvG2PiH8sV/YFjQ8qlCu2PItDf1wv
         aQ21nGlhOF/YFqDNky0dVgMHTF1ApaJNxKgz9lpEeD6yNMyQFXGMRhxRJ44GlEIcbS4m
         YmxnjWviM7nvMF/lIVIiE0EzMi5h68PcEjvQu0Q+doGhECaeg7z+wv1+MPTKYdKH/OlN
         io4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630695; x=1798235495;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CrtgwD70VqHhhRKOdqbzykgF0Lew/LzK8BbJg3weaLo=;
        b=LnOpmKYLM7krvnzOd/DlijSnaYd5LJlPRhFotKLpVTFh4LLuuh/A68xfnXlCtouLke
         EJOEIFooZkxcAA5tlJAzEs3oUp8Vg9Mog56Db2Z4ZIeFjd9WaEO3WhYMW7UA7gQDD15d
         YHl2+X9VEpzCQoIdvj0vb19dKBcCmnETQs+j1SlFeJeh946qSzo0pgepwRPmj8r6k73n
         E2RTNt0UkdwzOlN9d3QcnMpXgdn1FNdqZE1UcZiJY51t2Yru/6PLQonxsJztEbFJmXiW
         casYVIu1Q+ttPn7zKA/LA/2Y93mUNBlhH1SwNIS1EF5P2JMmU7xGYOh7ffWkGS6e331e
         25YQ==
X-Forwarded-Encrypted: i=1; AL+hErGqYYjIzqyXMTb+/os7vQrqXERd5LQuRunHqy3iBEKMTalBoL8jGxORtnBz3fLzanPbzSgM68FCGdQzdQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE/bOP6QWzJYGmbwCDwf9FIxpE7HDPFl5MMjkl8vStRmN3iR9oL
	WhrFpEl0WmFjDiLUb+FotvxYydilJhEsQjZjFxXr2LZLgeVpphgFhNab
X-Gm-Gg: AZFdTZdXzLV7CwurmbebMekAFgJQkOhhS/lZG4m2KdRj0Y6G9naEJ/IubHBuRU3Zttn
	UBArmN36aDIRIOR5GQCA3KCirs5xDKhTjY7nme0xsNMF4a5Dg59wXivX8lDXQoLdsL4E4Xq8Bl6
	dU9vtNiLqxRHX9ov2J7ZC6MeCcDb+JtFJpumZDd51RDzu+lcvcb+RePQV6MTV4Q1UwgwBKlN4tS
	DKR8NAv1M/XFPukKKBvNmd5jM9jv660PmnBQiEj3MS65GdJGASOjZ7r/sUyY4t9dzKCKA/+k+NH
	P0DGvXXOW4MK2w9OUnl9mLSQPFLCZhEzNcQzHw/Obs27S+p1SVC+PWTjS4xIpV3Sl6zHdohrrrU
	3RyKVRtAcPkXxvikszXxs5Kii5AdCQM4sFEPIVRCmu8hLyDvuWbdl/0scR6D0WSWAuo2+psfiJN
	pu+a29Jp5DY8GEqM43iFosMP5x2sI4PCjZe2OXkax2vNiQTEuJwa/35ybT10saX0CJ+DGTfkfOY
	mzNMgeBJZ+WVJZudj4Uw+/nIT8ug45YlSd8vgQZo9jNi102Zam2BTCB4qTHc1yOwVJFBq+OpeOi
	E4y56MLzUObUNg4HmW6nmAESGKnbILVqZRUgFp22tl+YGL5lk1UmPfl1y5HwGjw57nfZib14VDp
	1JSL4RjYmrAcul6ybfgdyDcIZN80CD4Yz+kEKyLmsPzsgTiMwwLhdDM7iMuOy79ndLkw3A2lZEa
	7jcO2uVlT5woOy2sAiV7CLkKGGs5qhbwoA/A==
X-Received: by 2002:a05:6402:42d2:b0:6c4:4db9:1310 with SMTP id 4fb4d7f45d1cf-6cb34dad20dmr4088238a12.18.1797630695081;
        Fri, 18 Dec 2026 13:51:35 -0800 (PST)
Received: from MacBookPro.lan ([2a10:3781:41a3:0:1d35:2350:642b:1849])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c971a5955fsm3177344a12.27.2026.12.18.13.51.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:51:33 -0800 (PST)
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
Subject: [PATCH 2/4] drm/nouveau: start GR before reporting GRAPH_UNITS
Date: Fri, 18 Dec 2026 22:50:25 +0100
Message-ID: <20261218215027.21486-3-janlugt@gmail.com>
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

On Tegra (seen on GP10B), nvkm_gr_units() returns 0 until the GR engine
has been initialised, which only happens on first use. As a result,
NOUVEAU_GETPARAM_GRAPH_UNITS reports 0 to the first process that asks
after the driver is loaded; later processes get the correct value.

NVK uses this value to size shader local memory. With 0 units, a shader
that needs local memory traps with "SKED: 00001000 [TOTAL_TEMP_SIZE]"
and does not run.

Take a reference on the GR engine while reading the unit count, which
initialises the engine if needed, and drop it afterwards. If there is no
GR engine, keep reporting 0.

Tested on a Jetson TX2 (Tegra186, GP10B) with NVK: as the first process
after loading nouveau, a compute shader using local memory now runs
instead of trapping, and GRAPH_UNITS reads 0x200000201 instead of 0.

The cause was found and this patch and commit message were written with
the help of an AI coding assistant; the testing above was done on real
hardware.

Signed-off-by: Jan van der Lugt <janlugt@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_abi16.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_abi16.c b/drivers/gpu/drm/nouveau/nouveau_abi16.c
index edf867c1fdcb..0ce9494f2cec 100644
--- a/drivers/gpu/drm/nouveau/nouveau_abi16.c
+++ b/drivers/gpu/drm/nouveau/nouveau_abi16.c
@@ -305,9 +305,21 @@ nouveau_abi16_ioctl_getparam(ABI16_IOCTL_ARGS)
 	case NOUVEAU_GETPARAM_HAS_PAGEFLIP:
 		getparam->value = 1;
 		break;
-	case NOUVEAU_GETPARAM_GRAPH_UNITS:
-		getparam->value = gr ? nvkm_gr_units(gr) : 0;
+	case NOUVEAU_GETPARAM_GRAPH_UNITS: {
+		struct nvkm_engine *engine;
+
+		if (!gr) {
+			getparam->value = 0;
+			break;
+		}
+
+		engine = nvkm_engine_ref(&gr->engine);
+		if (IS_ERR(engine))
+			return PTR_ERR(engine);
+		getparam->value = nvkm_gr_units(gr);
+		nvkm_engine_unref(&engine);
 		break;
+	}
 	case NOUVEAU_GETPARAM_EXEC_PUSH_MAX: {
 		int ib_max = getparam_dma_ib_max(device);
 
-- 
2.50.1 (Apple Git-155)

