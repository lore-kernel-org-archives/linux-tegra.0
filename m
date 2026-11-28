Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795900567;
	b=o3kRjg85V+kCSZwNAwRF4dVdTbFDmIDoJzJiF2RerocTCPNDuf0LMDGvpZn/Um7Hj5cm
	 +WOfbJF6ULNVmHwFMTUJw9uPcp2o35LAUdtVRs1SLHC7j5eTVblQ8H8volML2ttnynX0p
	 EemYEJbBm68z8cRTrCqafC4zkIEv34yeRaWpGF8D9ajDDMRZ03jT3OAGOp7jofzCzUmYW
	 iN8IsFj9q7RAjoHbSqtVly6dAshgnPI4S6n894hHlVLdlhHtxB/HZgL5iuddMu/Nuwy0Z
	 fDHJCNY1iQKaEAXfjSPUAa2GCXrzBWXRPbQ5OpZ/BZqLHwOl9qBdfVcPJiOVdLLJ9hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795900567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=76PjzAMN7eMk1VIKIHeFhW+GsyPoOfFkOqyVIXrrbYI=;
	b=br2iZVk8sNgKJFZIoSrH/QhKx0TPtd8AqA6bgnEdMnQiEIxJcRV4SQiNE3fh0HmBe6aO
	 5Idq0QowNPyPhURFBSnqFQmWZGuCUn3rX4JI5vI5zx6yyIKNK9MVOQ2u+UUfmtJoRWVRa
	 GzdLZIpD8q+IdlCn/uCzXso9iZgTFD3ARzjRYBhnscgSRkUIypeP3LHvzk9DOJxdb1JC0
	 CqF1jBdg2v7ikt6oyg66TkjUjqg2tYq8R7/vY5+mF+H/yCBJ32i+oY5yGlnWUtATZz/O1
	 2U99pkMizkmwRAhvZgD9EoeGRcuA/ykc4ctRxA2Xa8U+OWieUWOo0z7kKqXCeYcvkQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUvOc8SF;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538F8606A31C
	for <linux-tegra@vger.kernel.org>; Sat, 28 Nov 2026 21:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 538F8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUvOc8SF
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6ba38c41804so10939180a12.3
        for <linux-tegra@vger.kernel.org>; Sat, 28 Nov 2026 13:16:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795900566; x=1796505366; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=76PjzAMN7eMk1VIKIHeFhW+GsyPoOfFkOqyVIXrrbYI=;
        b=mUvOc8SFxpIObBkbb9jXwYqsrnljMlLhHtLkkyiHuuNlTIwLzdctWaCV0C0tOgf8Wh
         REtOsm3oRLM9eC9WeAUpcj8m89uksqNmMDnGJmrzni50TOieqf/XBUpyOcSPF3TyNrXT
         rrleZ2UPdz9R+KeDmsi4ViuVv+PqZxdfp4EZZy1asXnx4GzR7vruBhu2ej8OCiNEVcGc
         WioaJwyVy9DNC/vBXzlaK2XEuTPG0xap1BQAMwa+5RzNIt6uRKtuq7BLMG15KBRy0BMo
         blwd+XQy78Vg0V/SK9cFLJCbCiS9sa5F7hzCE4Wdk6Kxvd4HUjNR6CtL53AluXNyzmgU
         uMYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795900566; x=1796505366;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=76PjzAMN7eMk1VIKIHeFhW+GsyPoOfFkOqyVIXrrbYI=;
        b=m7QHOAkUI2EIyGOzoCgEiYX2ioYrbFavHsp/I6D8MnHrS8FBgGZuPNvRQZwuMX0ZnH
         8NOsxyEGGTSpGdiCIJA5/kNuhZszTAWt+pyqrrDLNiLkhg9lfzMeC749FWi7fm6GotXO
         fhJcxCHa8llaxY2SUGe71D0DHgXiYDL+F0dxn5cdrxG54FJFmklW8TEB/H0htGPYst+w
         4YYfi+0PTV4uAAEet+FVxVDDwcRaIDiBMHCszN+BQlFLHjZ9vH/KceARgY7BYapO10Az
         t5tpKb1dNEb5l+8tdB9uXjQZ1EOGDQ7Gwh8mj7hg7+KAI6msiAU9llgm0agf4Nk+j4Ny
         Alrg==
X-Forwarded-Encrypted: i=1; AL+hErEMvo4n3Ui7ga8vd+YxMtw+dx/AnwIczVzc8QbBsvd9tT8PXIJmAdiAXJF+PSDOINFeyLLIiyUB4d2naw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Qr1d1UagpSclNVTBnkuTqza32tv+Yut5bKw7HzXCkqRF7J3+p
	LSWo8y6rH90b3UUjxfhz+NqA/23jkG/mFYaSOVu1M/VjlInq2Do2H44I+Oaw7IGN
X-Gm-Gg: AZFdTZeeyZlwhOzilZUWHUPzhZmrmrHCmSJPzqjWGkemDO6KWqY3LfqYAZt1vdhJbIW
	6y7OiaQbgXjw/KiQs/dsg+j/WEFPcucwO+FJ6rdFu3zivHfk/LKPZBB2H2sMCAtONOKFIukW0AK
	4jVV3AFIBirmtmmD7o+wpCvdiuyoqhTZsGHQDDKMT4dpG1ghPbuJSI3hgRuOaeINDCBzDJXIuR0
	OnYhhm6GoCHnsmtQhH19SEhlTDkiUs8iBw8qdk1LBJW/044MiskHZoXkySvwVjZ4xQPyL3qO4tA
	KDR4Bvi8FZw1AGGPxK+kvovoVG4FRC0weVsyzIHxtYYieVN7+TAEOIE5jVA6eRVJamG33xLJsU2
	vQTaxL3Rc7wdjCXoAQBL7W2vnbVcoQzoDf6OmgQsCrCNgs+hwx4O387bjIh/QO+M8RNKhD8Wavd
	1+FenyspgI/hULkGy0+SdrzMChOfVUxw5yY+P+dZbhO89vORyCBnqlkXLD+cW68KY5b6anueuYC
	EZgM5FIEmXauVniBcVbV3stOZPlOpNl+noUUzG34QlQIWCm/BONFn4IXTaGUUU+PDLL7zT0XjNY
	HIIs6jaTm8stqBvfEqWVYrzSA0Q2Kt4bj1EDhOok
X-Received: by 2002:a05:6402:3645:b0:6ba:c85e:c0e0 with SMTP id 4fb4d7f45d1cf-6bac85ec268mr13837217a12.28.1795900565417;
        Sat, 28 Nov 2026 13:16:05 -0800 (PST)
Received: from [192.168.0.15] ([2a02:a312:c59b:a180:251a:f25f:80fa:af1d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1d49d992sm5606854a12.26.2026.11.28.13.16.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 13:16:04 -0800 (PST)
From: Artur Kowalski <arturkow2000@gmail.com>
Date: Sat, 28 Nov 2026 22:15:54 +0100
Subject: [PATCH] drm/tegra: gem: Implement vmap and vunmap for in-kernel
 clients
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-tegra-drm-map-v1-1-1f1a43f0ed8b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMTQ6CQAwG0Ks035omTP3DuYpxMTIVawKSDhISw
 t2Nunybt6KomxZEWuE6W7HXgEihIrSPNHTKlhEJUssxBGl40s4TZ++5TyOnk5x1n2tpdgdUhNH
 1bsvvu1z/Lu/bU9vpm2DbPocdLGVxAAAA
X-Change-ID: 20261128-tegra-drm-map-a729e4d02835
To: Thierry Reding <thierry.reding@kernel.org>, 
 Mikko Perttunen <mperttunen@nvidia.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org, 
 Artur Kowalski <arturkow2000@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2578;
 i=arturkow2000@gmail.com; s=default; h=from:subject:message-id;
 bh=CEX4j6r+7ae+LjnvcBY5SSUj+nq+kGPPOkPBMq2bTck=;
 b=owGbwMvMwCVmYeTc/TaVxZzxtFoSQza3S9+fe3ITihMuh05gs6/a/u4hA/O+nXtf+t6Wqfurm
 iw7a/v5jlIWBjEuBlkxRRazh0JfeOZ5vd/wcmsnzBxWJpAhDFycAjCR3BqGvwJHlwXkfSv5rbzk
 e13JBHGmvJymm8qiG1ROH7VdxXaho5GRYem8JR41+569ecbRVi5nLdh8uH8hu/P2V0Ff5H9/veU
 7ixcA
X-Developer-Key: i=arturkow2000@gmail.com; a=openpgp;
 fpr=F60710C8D69E03A01A2801CD87A47D20C2709637

In-kernel DRM clients map their buffers with drm_client_buffer_vmap*(),
which go through drm_gem_object_funcs.vmap. Tegra only implements vmap
for exported dma-bufs, so drm_gem_vmap() fails with -EOPNOTSUPP and the
drm_log client sets a mode but never draws anything.

Implement the GEM vmap/vunmap callbacks with the existing mapping
helpers, and make the dma-buf callbacks use them.

Signed-off-by: Artur Kowalski <arturkow2000@gmail.com>
---
 drivers/gpu/drm/tegra/gem.c | 40 +++++++++++++++++++++++++---------------
 1 file changed, 25 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/tegra/gem.c b/drivers/gpu/drm/tegra/gem.c
index f76af733ea79..e52d2ee9f69c 100644
--- a/drivers/gpu/drm/tegra/gem.c
+++ b/drivers/gpu/drm/tegra/gem.c
@@ -293,9 +293,32 @@ static int tegra_bo_iommu_unmap(struct tegra_drm *tegra, struct tegra_bo *bo)
 	return 0;
 }
 
+static int tegra_bo_vmap(struct drm_gem_object *gem, struct iosys_map *map)
+{
+	struct tegra_bo *bo = to_tegra_bo(gem);
+	void *vaddr;
+
+	vaddr = tegra_bo_mmap(&bo->base);
+	if (IS_ERR(vaddr))
+		return PTR_ERR(vaddr);
+
+	iosys_map_set_vaddr(map, vaddr);
+
+	return 0;
+}
+
+static void tegra_bo_vunmap(struct drm_gem_object *gem, struct iosys_map *map)
+{
+	struct tegra_bo *bo = to_tegra_bo(gem);
+
+	tegra_bo_munmap(&bo->base, map->vaddr);
+}
+
 static const struct drm_gem_object_funcs tegra_gem_object_funcs = {
 	.free = tegra_bo_free_object,
 	.export = tegra_gem_prime_export,
+	.vmap = tegra_bo_vmap,
+	.vunmap = tegra_bo_vunmap,
 	.vm_ops = &tegra_bo_vm_ops,
 };
 
@@ -718,25 +741,12 @@ static int tegra_gem_prime_mmap(struct dma_buf *buf, struct vm_area_struct *vma)
 
 static int tegra_gem_prime_vmap(struct dma_buf *buf, struct iosys_map *map)
 {
-	struct drm_gem_object *gem = buf->priv;
-	struct tegra_bo *bo = to_tegra_bo(gem);
-	void *vaddr;
-
-	vaddr = tegra_bo_mmap(&bo->base);
-	if (IS_ERR(vaddr))
-		return PTR_ERR(vaddr);
-
-	iosys_map_set_vaddr(map, vaddr);
-
-	return 0;
+	return tegra_bo_vmap(buf->priv, map);
 }
 
 static void tegra_gem_prime_vunmap(struct dma_buf *buf, struct iosys_map *map)
 {
-	struct drm_gem_object *gem = buf->priv;
-	struct tegra_bo *bo = to_tegra_bo(gem);
-
-	tegra_bo_munmap(&bo->base, map->vaddr);
+	tegra_bo_vunmap(buf->priv, map);
 }
 
 static const struct dma_buf_ops tegra_gem_prime_dmabuf_ops = {

---
base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
change-id: 20261128-tegra-drm-map-a729e4d02835

Best regards,
--  
Artur Kowalski <arturkow2000@gmail.com>

