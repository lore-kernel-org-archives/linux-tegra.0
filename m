Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630699;
	b=wMmoLy929Rga1nASlQzi9PoG1hs8eSeH44S0A+/OX5R4XVW1+oKG8dAARaQh4c2mxaaG
	 Ub/KyLozjE3m1Wq7P77doaWrltLD2mR+7YXIFUIJqMFpAFFJNDuDwQPOfE6Z6J1puY0ax
	 Ya8a2mni/rrdIcq9RGJx30cnVb45es50JEFrq7KjEZkiOWtrDXruNWr0/q2c0AFzDKgB5
	 Hj2rQBelWaLc9NviL5kPWhMWRK1R2Kh1K1v3xSQQgK0hmfbb71ao6uRhUmUJZsYPu2ujG
	 pfkiDNNF+RFVa1oiAC/Wf9rf9P/PwT1Jf/VW3H3gghFuTpXz4J4KSpMab5mNkP+2MFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KXX1vmqoV3lcIMvaU5ChK1f216Ln/E2vrCe01F774AY=;
	b=sjP4UQwJeAWIRB/InANRtabC6ltd2spaXIKzQj1hiyW/IxNkGEVRV+brqkDiAjmqx4BI
	 pAga9azT565IjSK7jQTxlxGJv32JhhyzUmjLKUrw5KkUQpDCOVKoYB41nHymJvZBWt7El
	 vh2JOpuY7n2zBKZgtv3fu7Rj0bpZjO6blFfIDcpQV3PPt2vfljXsu1XfNiO/CYiT1dIAq
	 2rmSRH1kjw3einPVCncxWlllCs+Y6vpZCvyAlX5MKDSYgaGbTNhdPTeAKwJS65YHwlDWl
	 9qEH1Hjn/qieuI/ZAvZMeQ1Z6xdGCP1Ldg9UFapKhvYi4MTBozEPnTI/tQ3rLRk/DmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0zuwiG3;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CB5606A32D
	for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 21:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40CB5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0zuwiG3
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c93c3accdaso1281839a12.0
        for <linux-tegra@vger.kernel.org>; Fri, 18 Dec 2026 13:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797630697; x=1798235497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KXX1vmqoV3lcIMvaU5ChK1f216Ln/E2vrCe01F774AY=;
        b=Z0zuwiG3RYBUbVLrD+d+aG1hQggj5FpSGXKv4APk1kKs9yz12ag4nc+cnReNI7q7H4
         BeMIZJnkMgBA6Ql3slYr4NoSkgg3wvL0/X/QGQWCfutdqmqRxVYLFTKQpmSGnxbah/5g
         IA7hmpwLcztGiZXpbX+CeY1CobELwycLEBFax1mGjz7OVwrMerexDPQ3qrWlR5GXGk44
         LyPYMQvdOxZ2kB6Tv1HBMTGKaW/KOYGw+PYx8uYjPoZ8/KKbnbGiQ5ShYzAkUy8JKpvp
         O3tJvOWCzn1esOM+8XEhpQz0Vyf5VwmuUM9J2b197cg8hsUtfe+pTt2ByQLfjmkqJQOD
         YstA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630697; x=1798235497;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KXX1vmqoV3lcIMvaU5ChK1f216Ln/E2vrCe01F774AY=;
        b=wv3cdugWdFgK2+ONWBWYBBlui/lAqpw7CTDYTMr6FaLdg8gES+JXTNBeASENsb/PsQ
         vzvwqMY2cXH8jbRth1bmCFjOzAKqvyJ6aD7ZcBYTpCio1/Klf2PbUtblYT4Wp/T2Q44g
         42BEp/90EuY1mdn6CFdTcbg8x7loDMkiARFOMqteqAkuTBqpTtc34jatwUJSQT0BkGI2
         frbOgXE4ycQO/xius16GtSj7xa7/R3OWFBN0CM09FdEEoeSaJAH2q96x5AtX3fbNxDxk
         M3+qMUEqalLtPhE6rI48fn8MwQE2M+BqcQ/Lgkbfh/cmxtJwSSdNu+ackowEfHNCkFJL
         6EJw==
X-Forwarded-Encrypted: i=1; AL+hErFqfrHXVOCmHycl8uth3APWgFOpZjUlM9luP7/Yk7sjGYzjMy2bom+stZElZ8wHTQN2prv24pFx6cIcRw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFxv0lJOijgcJJoE6eO+3mrWMA0++GQXZMfjme25gQzrbwHniXE
	vo55C5wX5QJVjT41jJlJO9wOPT6AiHBjp0p+4sj4fPJ8LUS0gpwWUr6i
X-Gm-Gg: AZFdTZcscm7jvnREWlyMrM8aN53XzCVmaFQ7UliX3+e3WrLHU/0r/156wf2NCgpIYjD
	VEoEG8zVB1azwWvWS+Lz6LLmaoe1nMa7JP68iOtvQNrsDiSSkrlBftVHft08wZAdx/nuk5ZtuZx
	d/O48tbOUqQBQfpZ7qWWqd+umsDlBOH6Sxr0I67QD96/3Y1RxNYemWhJLkDEssZuTNPPO/9XFbz
	G6jRknkpLKJlCx6tJgWV0lcRqbLyky4ZD2fVkmq7CtLCbsSZFDs0fWtVUAX4xTOo9/8KUBzI8EE
	oWUhS2MamMJOdDAsDgzsRU07XXBCSc6hx2hBN9UQy1eCuKxWabmextawb2dY5UaJUE21a2w3AIs
	xFyrNJYA8OW6S4P0ypvoE96HHHu75//9IXHcMKBpPjK0ZJqCMqi2OJFKWLZWQ2eCATDlC6RC3hk
	zHh2MYYpaSRCSo3hHijl6xifNi3WTj5O6UmTd4/AVRfh/ZR7gHm3ufAQk0/XjI05PEgdWLIPs9J
	75xOB6HzDHHKHOnGhztL8zAH/Hi8cTPj3kTxwvKB6NrriclI3FpCde2YxK4poZhD6aDwR4BqN+M
	86GmVjilFJpAxFxQe+IR29XEP2w9FewrgU5B/miSkbR0lMOJ7lwZwjjS/5TL7bApr+t0nEJeij/
	cFk5Qq2/LzsJSnEEAV043wTJZ/NRJ6Ilq+4IERSQwZcCr38bc2FnevQdfnSOgMG3rzzN8gqWlAZ
	MGnDFgMi3xCmWX4MKlFcaJN1TMKskujPUrpQ==
X-Received: by 2002:a05:6402:548c:b0:6a9:8863:ada4 with SMTP id 4fb4d7f45d1cf-6cdb43a8ef7mr763634a12.3.1797630697480;
        Fri, 18 Dec 2026 13:51:37 -0800 (PST)
Received: from MacBookPro.lan ([2a10:3781:41a3:0:1d35:2350:642b:1849])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c971a5955fsm3177344a12.27.2026.12.18.13.51.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:51:36 -0800 (PST)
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
Subject: [PATCH 3/4] drm/nouveau: don't wait for idle when a BO gets its first backing
Date: Fri, 18 Dec 2026 22:50:26 +0100
Message-ID: <20261218215027.21486-4-janlugt@gmail.com>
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

Since commit b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI"),
buffers created with NOUVEAU_GEM_DOMAIN_NO_SHARE use the VM's
reservation object, which also holds the fences of all GPU work
submitted in that VM. nouveau_bo_move() calls ttm_bo_wait_ctx()
unconditionally, so moving such a buffer waits for all outstanding GPU
work in the VM, even when nothing on the GPU can be using the buffer:
when it has no backing memory yet, or when it moves from SYSTEM to TT.

ttm_bo_wait_ctx() gives up after 15 seconds and returns -EBUSY. While a
long-running job is in flight, creating a new buffer therefore fails,
and userspace sees an out-of-memory error (VK_ERROR_OUT_OF_DEVICE_MEMORY
in NVK).

Skip the wait when the buffer has no previous placement, or when it
moves out of SYSTEM placement into TT or has no pages allocated yet. In
those cases the GPU cannot have pending accesses to the buffer's memory.

Tested on a Jetson TX2 (Tegra186, GP10B) with NVK: a llama.cpp
benchmark whose compute jobs run for more than 15 seconds failed with
VK_ERROR_OUT_OF_DEVICE_MEMORY; with this patch it completes.

The cause was found and this patch and commit message were written with
the help of an AI coding assistant; the testing above was done on real
hardware.

Fixes: b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI")
Cc: stable@vger.kernel.org # v6.6+
Signed-off-by: Jan van der Lugt <janlugt@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_bo.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouveau/nouveau_bo.c
index 6dcb92575eb4..a5bfeac0870b 100644
--- a/drivers/gpu/drm/nouveau/nouveau_bo.c
+++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
@@ -1162,9 +1162,12 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
 
 	drm_gpuvm_bo_gem_evict(obj, evict);
 	nouveau_bo_move_ntfy(bo, new_reg);
-	ret = ttm_bo_wait_ctx(bo, ctx);
-	if (ret)
-		goto out_ntfy;
+	if (old_reg && !(old_reg->mem_type == TTM_PL_SYSTEM &&
+			 (!bo->ttm || new_reg->mem_type == TTM_PL_TT))) {
+		ret = ttm_bo_wait_ctx(bo, ctx);
+		if (ret)
+			goto out_ntfy;
+	}
 
 	if (drm->client.device.info.family < NV_DEVICE_INFO_V0_TESLA) {
 		ret = nouveau_bo_vm_bind(bo, new_reg, &new_tile);
-- 
2.50.1 (Apple Git-155)

