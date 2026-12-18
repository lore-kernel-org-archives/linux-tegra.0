Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630694;
	b=aWFfDgg2NPqKd/DDQFZYPKtPhkBjutDEIyMAos8bLdMiDZqiOiPMxByoZiVHAItG0atI
	 jM7dC8jc/Vde30mjWyo2zQg2m4bDls2avsdeHrdzKERVgJEcAKUJkiAKiXfvisliyfJj1
	 5cSwTfl7SSDRKQON0qakiErymUFZtJAcmypn1YypkKctwXpmrbHGwP08RYXnclSqOjetw
	 9/z9AFMcj1lfE1JHqqaEIEipiFTfeZtz3Oq3Rk3Fr/Qfsr8JuKhCjk6VmmzSykFaniv1d
	 xO0Vx2UvhWk3XpQX5is/1XBXuTXu+fShAmIuKUyrqbmMkFHWScxIIT7o/NamIz/0WDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tiZp2pCAnMdnVpOXzotA8tfgfqlSPYbK8HpXbe/PMdc=;
	b=L/wMaj7fggm381punGXe1CYpDsXBKC23URvjHf4ns4DVWKfVsOU0WHNp5eS11SAgTV5i
	 dmI8ckJC9iRy9xZ31UWGtjXE81Lxorn1yEDjLqNNR+Q3nLlavVFyr/ejfNMhs6doiPlTc
	 9i+kYQ14H5n2BePsDwhcuI5mVSU9B1rvFxtvRZ7yDCedyWpdjBPIDFCoFagoIL/NG9h0N
	 W978NkxsZAJmymnsrrgkkpdDNbhNOmzSq8BUiRChSaJWxMmLo7QDOWhialzevt2jrzSrj
	 FuS+gGzvdScv3LF1y34k6Y9zLaumFZ9lZ3S+WsrJB0hLTr7vRQnjVI+VMGRtt5OqhIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=przFugwx;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A584E606A32E
	for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 21:51:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A584E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=przFugwx
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso3091497a12.1
        for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 13:51:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797630692; x=1798235492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tiZp2pCAnMdnVpOXzotA8tfgfqlSPYbK8HpXbe/PMdc=;
        b=przFugwxcN0FqjNx6khcHjHtXW4Kx/sQxEgzy5Of+hP5BAzlfMMz56DZaXR23RMKmZ
         TZUctb0U2SyxtQXw8t5f01ImC5hvyqbvSi+DqE204qDTqZklE/mUIi9xbnI3P/k1C100
         9v8+b/KmWQZiCd8j+FwAln3StfSZkQrTV4wpDDXLsmq5BDyEAaDOVFIyccRNjcWrEMAV
         xuyTwjQvu8vpx65X0SwQ3bb7MoIcHdI3brajz+ZFmebGValstGr2ll0VRdVhg51Q/MUF
         DwQfWuuXrFpgNyaQ+lIHr6hGUgC2UwI7QP/V6C0Oka0gSjjl2827go54TiRzZm7pLRzR
         Af1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630692; x=1798235492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tiZp2pCAnMdnVpOXzotA8tfgfqlSPYbK8HpXbe/PMdc=;
        b=j8A1Pb4sPUuAE4ANNEMJ4XY7PMAhyEb6AjsfiBoz3/rebckwaqw0Xen5Yae2N8f9oz
         KgaElckW6+ldCZJ9K85bhNXuiVbaHiRo7plUTHR7yzS+WIAzPn1jCK5kcmTK+riIXYV9
         b35p5F1CV/mL6Y1KI0Oju+xOynJrWur0wQmrUnGjyzz0HWux9vrCyVv7DB6v5cWkmKg9
         xn8N1XanbL8aILuHjmATfFBpxi7Q/tHWbzYRVmvpDCrmm1Jb70hEPlhXrYfNc1HrK0qf
         5q/Tfj1liSGzckqzEpL1XyvJFym1AWYDwqoX10nuQ6T8N6zTnQbBMjz66MOoiSl7Xqxg
         j9Xg==
X-Forwarded-Encrypted: i=1; AL+hErH/UzYjseGg5jhj8u0/eO8FisA0LGHVe3MYSb6WOuxEgU+Ev6ZxQSRt1a4rAif7FMjumUtUrMe2H8Clfg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFjuftCryGdE7sZpXSbypiXCCfkyX6X+tj/CopGSqi5vBhyyTJR
	bX+YGGG/0r9Y8XfsGPoyCU3Q3Cc3wUxCK9Vd9SHyi1jCR2Px+cVxYRXO
X-Gm-Gg: AZFdTZc+aNTLQ+zE/dBFLZPotoJh6ItfvyGV20zy4TyY+8DZ9078JnXLvfvpjh+TL+n
	zNSZWjK5BJstFacUmPv/FXVBs2t4fxywVBNR4QyKKIz9OjHCKkBxFoErzNRq3gk/dSAIoI4IdHO
	VqhyIpXIq5+FovrkfKcJ4kyK62ZDO4q7bZYPjnbnxYe+pamh0PtK8z07HWmfxTFWS4Gdk0QEAKA
	DWz/txfJb8G4+dLQKFevsKocSObJwV6X19TOEqz3kzCmF0z9myFBv/0ika0Fx3EpOLXayEPAefZ
	yH+EfRJ49TKN3h65QTdqVGJ7PMQgEmowrlt0wNMZjRacPJlhUhvPo5x0n11ocCDxolpt28pOZgE
	WS0fw7YzW5zOjxo/WpWidqmFv384gB4IOBPyz1uFpDckmfpV/brIgy2dWWNhgPzRkw555XDZph6
	oodolnGn5kw1x7Zu37+2Bu1qqsQZCu7TD7vRBhXjTOLfgF44yNMHdqV/6TtIhRcgOIol8P9E2fB
	MdJ8XmBO3OzORMlUzTIya+qZhuE+K7I6ztXhIPXBbBFXNWgXoN0RlUu8O4vGdCujOrGyvokRfnX
	Kzqc3LFt5p80snXyAgcVz3w2oG6dCthmNrScPeLZlsi+m4WpI302O72LpqUDyiGVCbOPn2bDTd/
	6vpAPz5IHQ64YPdVYAVjLUP8p1Zs/k49CJxgTSlgSumXLN9s8sM1HbxcV4H2Z9pDudWLyTBRqsA
	4vav3UqYkbaE27nNwZq+1hYXbb9O9tRitU3A==
X-Received: by 2002:a05:6402:915:b0:6c8:2588:5e72 with SMTP id 4fb4d7f45d1cf-6cb35f32801mr4363620a12.29.1797630691965;
        Fri, 18 Dec 2026 13:51:31 -0800 (PST)
Received: from MacBookPro.lan ([2a10:3781:41a3:0:1d35:2350:642b:1849])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c971a5955fsm3177344a12.27.2026.12.18.13.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:51:30 -0800 (PST)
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
	Jan van der Lugt <janlugt@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/4] drm/nouveau: sync channel semaphore before CPU reads on Tegra
Date: Fri, 18 Dec 2026 22:50:24 +0100
Message-ID: <20261218215027.21486-2-janlugt@gmail.com>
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

Since commit 862450a85b85 ("drm/nouveau/gf100-: track chan progress with
non-WFI semaphore release"), nouveau tracks channel progress through a
per-channel semaphore buffer in system memory: the GPU releases a
semaphore at the end of each push buffer segment, and the CPU reads the
GPFIFO and push buffer GET pointers back from that buffer.

On Tegra the GPU is not coherent with the CPU caches, so the CPU can keep
reading a stale copy of the semaphore. Once the ring fills up, nouveau
never sees space being freed: waiting for space fails with
"nv50cal_space: -110", the job times out and the channel is killed.

Sync the semaphore buffer for the CPU before reading the GET pointers.
This is only done on SoC devices; discrete GPUs don't need it. Mapping
the buffer uncached also fixes the hang, but added around 100 ms to
every submit in testing.

Tested on a Jetson TX2 (Tegra186, GP10B) with NVK, by queueing 20000
small compute submits back to back. Without this patch the channel
hangs as described above; with it, the run completes in about 4 seconds.

The cause was found and this patch and commit message were written with
the help of an AI coding assistant; the testing above was done on real
hardware.

Fixes: 862450a85b85 ("drm/nouveau/gf100-: track chan progress with non-WFI semaphore release")
Cc: stable@vger.kernel.org # v6.16+
Signed-off-by: Jan van der Lugt <janlugt@gmail.com>
---
 drivers/gpu/drm/nouveau/include/nvif/chan.h |  5 +++++
 drivers/gpu/drm/nouveau/nouveau_chan.c      | 11 +++++++++++
 drivers/gpu/drm/nouveau/nvif/chan906f.c     |  4 ++++
 3 files changed, 20 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/include/nvif/chan.h b/drivers/gpu/drm/nouveau/include/nvif/chan.h
index c329a29068d5..71c694f29db3 100644
--- a/drivers/gpu/drm/nouveau/include/nvif/chan.h
+++ b/drivers/gpu/drm/nouveau/include/nvif/chan.h
@@ -42,6 +42,11 @@ struct nvif_chan {
 		u64 addr;
 	} sema;
 
+	/* Optional: make GPU writes to the semaphore visible to the CPU
+	 * (non-coherent SoC GPUs such as Tegra).
+	 */
+	void (*sema_sync)(struct nvif_chan *chan);
+
 	struct nvif_push push;
 
 	struct nvif_user *usermode;
diff --git a/drivers/gpu/drm/nouveau/nouveau_chan.c b/drivers/gpu/drm/nouveau/nouveau_chan.c
index f142f6310596..bfb9497e466e 100644
--- a/drivers/gpu/drm/nouveau/nouveau_chan.c
+++ b/drivers/gpu/drm/nouveau/nouveau_chan.c
@@ -357,6 +357,14 @@ nouveau_channel_ctor(struct nouveau_cli *cli, bool priv, u64 runm,
 	return 0;
 }
 
+static void
+nouveau_channel_sema_sync(struct nvif_chan *nchan)
+{
+	struct nouveau_channel *chan = container_of(nchan, typeof(*chan), chan);
+
+	nouveau_bo_sync_for_cpu(chan->sema.bo);
+}
+
 static int
 nouveau_channel_init(struct nouveau_channel *chan, u32 vram, u32 gart)
 {
@@ -466,6 +474,9 @@ nouveau_channel_init(struct nouveau_channel *chan, u32 vram, u32 gart)
 			return ret;
 	}
 
+	if (chan->sema.bo && drm->client.device.info.platform == NV_DEVICE_INFO_V0_SOC)
+		chan->chan.sema_sync = nouveau_channel_sema_sync;
+
 	chan->dma.put = 0;
 	chan->dma.cur = chan->dma.put;
 	chan->dma.free = chan->dma.max - chan->dma.cur;
diff --git a/drivers/gpu/drm/nouveau/nvif/chan906f.c b/drivers/gpu/drm/nouveau/nvif/chan906f.c
index c9cfb85179b0..634b040c8fc1 100644
--- a/drivers/gpu/drm/nouveau/nvif/chan906f.c
+++ b/drivers/gpu/drm/nouveau/nvif/chan906f.c
@@ -53,12 +53,16 @@ nvif_chan906f_gpfifo_post(struct nvif_chan *chan, u32 gpptr, u32 pbptr)
 u32
 nvif_chan906f_gpfifo_read_get(struct nvif_chan *chan)
 {
+	if (chan->sema_sync)
+		chan->sema_sync(chan);
 	return nvif_rd32(&chan->sema, 0) >> NVIF_CHAN906F_GPPTR_SHIFT;
 }
 
 u32
 nvif_chan906f_read_get(struct nvif_chan *chan)
 {
+	if (chan->sema_sync)
+		chan->sema_sync(chan);
 	return nvif_rd32(&chan->sema, 0) & NVIF_CHAN906F_PBPTR_MASK;
 }
 
-- 
2.50.1 (Apple Git-155)

