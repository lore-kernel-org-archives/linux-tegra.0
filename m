Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630683;
	b=u6dwETTv3T1OSiw+X5TxDx0ShM4Tk1YwIbIlr3VN23RxCAKVQQ7wNRsTB9wgC95ai1QQ
	 D6r9X7j4v826NN0AiO/+Wyq629wy1jEUD7vWQJmEX352syM+xdmKpsVv/gjTD4nNOdcUT
	 sa6zv4rLrgd7vQnNFRbI8ZKudu2drNH0+gMYwSIVMIlg6aooegK1V4xtNAD9veq1u8IET
	 0oJgj51b7dc6UVdPTQJXgPKhCtif2fusRdFZe1WuU5HgWR63H/c1Y5XblB1MOVgnk4/y5
	 gJcAWTmM4x7qRJxlx7ZqlGMECRlSOGq4WBQosi5F5Y067iV3rhBTrYcB/ASvKSK3D9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0IT/EmhDSz1JoFkFhYcfMHPaNOGg4H0CvUfH/Qvos3A=;
	b=eR+0QWatwAxTVdeYmgovptwBdXLLboG9wOLiD+Wv+EkTs/ZWjE+2NdPVId/A1+w0CT1R
	 AfoUWGTMBOlugqCf9IkiefK+Bfq8BmC0TOKPLG+yrCGm5Pe2sGstqdsd7LHWMZ6LDnJCf
	 zZTEiyAa74ceYZm2CRaJc2ZMtvp+ypd4OM7iCD5RVKkRgDJ30JMjd/3DxRsb71b/Oppi7
	 TbmcHFXvxFiVgo4t1aWQsNy+kq01hfqeUKgEDYo20bAoQNpi/T4+1ZnudW7ZHT7MvdUe0
	 Mich7UGdLy28VMNkaQPF3UhHraP4sHlwUahhVNCqPH8iq8vyClr3T4OYcvNaIM8G+Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iEkoVYXN;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 278B0606A334
	for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 21:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 278B0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iEkoVYXN
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c93c3accdaso1281457a12.0
        for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 13:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797630682; x=1798235482; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0IT/EmhDSz1JoFkFhYcfMHPaNOGg4H0CvUfH/Qvos3A=;
        b=iEkoVYXNS1dmr3WJhE+8IGVoqxIBYhLxMc8efi9BQZrK8TwErpvkN+WfQ1aMV1w4JV
         +ZP/+d0XJryyMfF1slJYWVoim29NpnNcr3sv1+SRcc++zMjKwGqK6P8I+/KW+Nqap3Q2
         FfYXYWlnRu+HYG+dL0E6E+eJSHwb9ykJpqa51anRn7FS4D+2qFTLBJoW6tNr5o/UCIqG
         M6Tf4wN+Wtp92pDGvVWK368nEFqblVVwrY64Ty0rSjNaU4CrWzf0fleNrbmraspTDS32
         xd0+QATk+IbTuSfhtX2H4YEkDThsMdWLz1CMJgtfNIwSSJp8YwYqOGHi/Q6ITlkA4YXb
         9agg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630682; x=1798235482;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0IT/EmhDSz1JoFkFhYcfMHPaNOGg4H0CvUfH/Qvos3A=;
        b=X8slWpgHW3XBwGs/E43Qf8RJ/yZlPbEMB22q5Ihs05Nrwcq33XS5HOmjWbQNQFLphH
         c+0i2rnt4Y7TXsmp8pL4cfMn7TS9n0IlK/2a2iO9lg6K4vX4kH13hEOeeHbQ7+g1DA1C
         4mWwJxln3HoKVi03Hv9Xwd5sPF/xDlahTdde7203grFk0VYTymJXhwWVZlJpV1LLOCbr
         lezdwgRrA3j3J9MpF0uPrsh3uFXBA56rkHRVs4osjIapl2y6q3MZwgWj4thbXT6yS2rE
         aCESPKyBqt9QJNIo2KxCzWxxeXKo2i9VLIF58JJIDIV2/N0H9SWicQ2SRvZk2mWi8MpE
         uUFw==
X-Forwarded-Encrypted: i=1; AL+hErFgBk20BbXNmJFZ2t7HOPv2wXS9gGnotjgY7pZeHprsK2bInAnXQtMahs0iLG2UK0drX9QPjYT3+6iBow==@vger.kernel.org
X-Gm-Message-State: AB4q+uFtkGjMTgn4W5jObJ9ft2lKwfPVDBF6+OnuK9Op74OrayyirMGg
	AY85eree8Ho7fmb0CUlSAZO7RAh8ljVDjn/2MjF6WOF+YSZIMSXtGx0b
X-Gm-Gg: AZFdTZcV1As35lVK9REoewpKY+hz+CZuI4rj8JY6jf0d7vN3WHmqT5WWvhzmZ//LwTV
	ixYB0oqDcvfJzEdPZaYOmGdHO+Ge26i7Ht5p+aWVSvY8+KcxCFHMZWqElcVZ/VcMLF6x2mjVjen
	pAcQiqCIlY/wC7noXbWZqlcIbrhC4UngPdjqMlCCYOR6dAJccOz1393kTjYB916cO5ifAn0Rc9g
	vmXw0TnOJqMrHYgiqrg5OxoLaI3u8Z2cO86vCp7vwxzKHH3a0jOrR3u5I97c1arENAmT/CDOHNM
	/ALCOK4EYp0kDI/cKURY0FCSli0LsnuSSqDX1RkkTvxOLPWt409mJnPd12J+k4vyt/IcFv3Nw3z
	eN57Sb3fJtk/c8ih3OAOAC1GGUTbNj1fYBfld+L+7CwF4osAZc/hU/Q44Dv9WO/HnHOXGRclxgu
	arMMQ8jYN2iAaL1yTgpUhAfzV3yP0w0Zp9M5JwZlK+KE5p6PQooeiPeV+Si5q+T7rZ5eC2aXjRf
	bzlBLk88yY3yCgTEBe8z6JwxeQE/5vSgJROPONEBmxfJtvsycmEwa09R0TPYnmcznOjhOsAiuw9
	5W/TXwApH0ogD78ujnldS8c3hHOi3pTjR8q47dGvFaygvt7bH9+PmyUzJVJjB3BQJTh+IEzIjIX
	S7Gsy9VsEr0gKgq7GYpoW3dRniHYeRrASzYmcRitIQJMMTo06bLNpioliKFuJsdxnhK21IdYHYr
	0Fsvo0J69910NFVF0bw1Bfiq3eBTDxhujgIA==
X-Received: by 2002:a05:6402:5165:b0:6b8:968e:a07b with SMTP id 4fb4d7f45d1cf-6cdb6856794mr585518a12.10.1797630681361;
        Fri, 18 Dec 2026 13:51:21 -0800 (PST)
Received: from MacBookPro.lan ([2a10:3781:41a3:0:1d35:2350:642b:1849])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c971a5955fsm3177344a12.27.2026.12.18.13.51.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:51:20 -0800 (PST)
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
Subject: [PATCH 0/4] drm/nouveau: fixes for Tegra186 (Jetson TX2)
Date: Fri, 18 Dec 2026 22:50:23 +0100
Message-ID: <20261218215027.21486-1-janlugt@gmail.com>
X-Mailer: git-send-email 2.50.1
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

Hi there,

I've been trying to run a mainline kernel on an NVIDIA Jetson TX2 for GPU
compute (llama.cpp with Vulkan backend). These four patches were
needed to make that work. I'm still working on making the performance
competitive with the latest L4T kernel for this board (4.9). I can contribute
patches related to that later.

<AI>
1. The channel semaphore that nouveau uses to track GPU progress is read
   through the CPU cache, which isn't coherent with the GPU on Tegra.
   With many queued submits the ring appears full forever and the
   channel is killed. This is a regression from v6.16.

2. GETPARAM GRAPH_UNITS returns 0 to the first process after the driver
   is loaded, because GR hasn't been initialised yet. NVK then sizes
   shader local memory as 0 and shaders that use it trap.

3. Buffers that share the VM's reservation object (NO_SHARE) wait for
   all GPU work in the VM whenever they are moved, even when they are
   brand new. During a long compute job, allocations then time out after
   15 seconds and userspace gets an out-of-memory error. This isn't
   Tegra-specific, but slow GPUs hit it first.

4. A job_timeout_ms module parameter, since long compute jobs can exceed
   the fixed 10 second job timeout. This one is more of a feature than a
   fix; I'm happy to drop it or change the approach if there's a better
   way to handle long-running compute jobs.
</AI>

All four were tested on a Jetson TX2 with Linux 7.3.9 and Mesa 26.1.6.
The patches are rebased onto the current master. I didn't re-run them on
master, but I can do that if requested.

AI disclosure: I'm not a kernel developer. These patches were written
by an LLM. It's been a back-and-forth, where I've focused on minimising
the patches.

Kind regards,
Jan van der Lugt

Jan van der Lugt (4):
  drm/nouveau: sync channel semaphore before CPU reads on Tegra
  drm/nouveau: start GR before reporting GRAPH_UNITS
  drm/nouveau: don't wait for idle when a BO gets its first backing
  drm/nouveau: add job_timeout_ms module parameter

 drivers/gpu/drm/nouveau/include/nvif/chan.h |  5 +++++
 drivers/gpu/drm/nouveau/nouveau_abi16.c     | 16 ++++++++++++++--
 drivers/gpu/drm/nouveau/nouveau_bo.c        |  9 ++++++---
 drivers/gpu/drm/nouveau/nouveau_chan.c      | 11 +++++++++++
 drivers/gpu/drm/nouveau/nouveau_sched.c     |  6 +++++-
 drivers/gpu/drm/nouveau/nvif/chan906f.c     |  4 ++++
 6 files changed, 45 insertions(+), 6 deletions(-)

-- 
2.50.1 (Apple Git-155)

