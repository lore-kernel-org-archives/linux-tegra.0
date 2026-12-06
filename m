Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573670;
	b=YC0rSJnNaFm8HkiFTWldVRzW6ekeNPBzhG5auNwY8szUvwYQMqr5PGF/RXDslXqUfRCC
	 cXM1VdYfMUSoOxXFrTM9o1GessBNFpWEBEqyFerutKPS0OW6a6NVwlrPS73CSHrOJ4QS1
	 twiZN/2oDN3OhWt+WLk3QDtuWuaXyMuz+OxQMKOKqGoMriunBnz/EdmcyrC/Yqc4FHgoB
	 mSRnfsygevO1lfz1ZX5t7RGErwivvMUR/sDQ1F3HOfBviWfKM/cp5/sQfr1xFa7HmOCu3
	 yyA4uee1eUQkaSR+KM7V15xp3t6U6A8yQxGLrs51OVS0nFMN2LCEDjC5ZKHaBQwyJVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573670;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=pY1JUBX248S2xsdeka2KMSYLU7bHXJb9U8IMzGsLpvc=;
	b=ny+orK+PrOTJe9B3CvTVb0ibwiL3tG25expFOb3QHNwT5K3mexntp/kKndi4SLvNADSs
	 WJwgBrH/F7BHEXf9s6OK8IUM8012Bt5VaRXkpYAoBxcd976odbgeExJAjsohK5aeoh584
	 T6fiiiPCYue5mBsuojTrcFqCigHoFTtSsql4MmD7sIsk2LN7zi1EMn+qkqJilgV+d+rOq
	 RuwbNv4zXrBT7De5VXJEplLhonL2wftOZ3+ujq+roJxWBftW1qnDd3FBgEotFrbbdl7p1
	 jIe3/1PxavelmIgs5XLj1lBEK///UmmJ/vdOwwZcGRt3UDrGvthsXJmzdnUN+aTYdGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lvQQNREH;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E41606A321
	for <linux-tegra@vger.kernel.org>; Sun,  6 Dec 2026 16:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78E41606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lvQQNREH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=pY
	1JUBX248S2xsdeka2KMSYLU7bHXJb9U8IMzGsLpvc=; b=lvQQNREHXqC99KfFUL
	MWfv0dTkHvL0ItoThHIssRZ8zYa5mOcJlcnoHrzfo+5GDhJrAM5wDvNQ2BthMGfT
	3bPuMftpDVu+Tj/gu6XbNaj6W1hFM7PXZPQq4waZALOC7NRDfmDhhS4fgsY4GwtX
	zVGEpnH2vp7X3yqsgedumOzWk=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgDXHyKmiRVr4oalJg--.48240S2;
	Mon, 07 Dec 2026 00:13:29 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: thierry.reding@kernel.org,
	mperttunen@nvidia.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	jonathanh@nvidia.com,
	digetx@gmail.com
Cc: dri-devel@lists.freedesktop.org,
	linux-tegra@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] drm/tegra: Fix a reference leak in host1x_reloc_copy_from_user()
Date: Mon,  7 Dec 2026 00:13:25 +0800
Message-Id: <20261206161325.3612749-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PSgvCgDXHyKmiRVr4oalJg--.48240S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Jw13Jr13Zry3Zw4kXryUAwb_yoWDWFc_WF
	18ur1kW3sruF4qy3WYya13ZrWIy3ZY9Fs3Za1Igayft3yUuF10q3yq9r43ur17Wa1xAFnr
	A34xXF43KFnxKjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRKSdyUUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7gmsG2sViakA+gAA30

tegra_gem_lookup() takes a reference on cmdbuf. If the target lookup
fails, the reference is not dropped and tegra_drm_submit() does not
add the command buffer to its cleanup list, making it a leak. Drop the
command buffer reference when the target lookup fails.

Fixes: ec73c4cfe7de ("drm/tegra: Prevent BOs from being freed during job submission")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/gpu/drm/tegra/drm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tegra/drm.c b/drivers/gpu/drm/tegra/drm.c
index 324480c87fb1..6814a8d4f164 100644
--- a/drivers/gpu/drm/tegra/drm.c
+++ b/drivers/gpu/drm/tegra/drm.c
@@ -159,8 +159,10 @@ static int host1x_reloc_copy_from_user(struct host1x_reloc *dest,
 		return -ENOENT;
 
 	dest->target.bo = tegra_gem_lookup(file, target);
-	if (!dest->target.bo)
+	if (!dest->target.bo) {
+		host1x_bo_put(dest->cmdbuf.bo);
 		return -ENOENT;
+	}
 
 	return 0;
 }
-- 
2.25.1

