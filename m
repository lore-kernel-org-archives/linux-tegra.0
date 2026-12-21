Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816183;
	b=iGn8Lqd7WWCgrg0XVu6AOiRIZ4xFz0nSGQwi/yhh5HoHKV/shcQaQ+eetPB4g96F0gZp
	 0HLrn84TW52OFRXAOasquBf85pZSBLuUZZCcSIpXd8o4zYKCkj1ls8+VoRUXJqMpR9BhQ
	 /wplxasKZ8GtQHZ2nAeP8MRyPLvRhAgr098AwkXtJhZ2axOwJc/TkMbz89gYuCtxkMN2N
	 47SA9fr5kdklxYLoY4AylyHXVyYf4g7bp4UkTTMafN4uwx4Eioft6kY+2eu8cIcVeqcIi
	 VAKUYaPw7/1XCQt3LD35l8lSCkUmYXu3HwGjlDPlwnZsFzfCdspwMCrYhD+VXHmEMMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cvu47+ST/CupLYY4UQ1/j+gvdvCeymYwbjqfX9GnP80=;
	b=LcRPhzvOvT6xiIky/26Y03EcW2CSFFU0LE57zJ7RkF/n4Pviniw5lntBdLhmoiuzZk6J
	 YMViehJ6LTFmD2bhrZNTjwpJdQ5VsZxZhuOCD1tSYCjwp66aXM9GN6tjMQ9ftM/k0Rz0Q
	 Wv/pdMxGYhyLM9EqT5iQK9numyxQXUy4/iNgSpdXplCwb6F1j8F0IR9iQFPvt2XRwNgSH
	 KdhxEgsc+KhjV6pE37r/8X5OvTxQ4vSTljh91/WDtp6ebjdEiZohLBcxIpdAVdZw39gQs
	 pMPR5Gs1nt4jn39MPxkOcJnmR7x+WQbO7KeXmfMhWSvm2Z3OsJ2dKGBX/BWC4My6Lfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWj6xmO6;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A587606A32F
	for <linux-tegra@vger.kernel.org>; Mon, 21 Dec 2026 01:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A587606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWj6xmO6
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55f19d45cf4so40285791cf.0
        for <linux-tegra@vger.kernel.org>; Sun, 20 Dec 2026 17:23:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816181; x=1798420981; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cvu47+ST/CupLYY4UQ1/j+gvdvCeymYwbjqfX9GnP80=;
        b=jWj6xmO6ONh0s6rusnVLnhso79AEk7AfcyXKOFB2xXdIgYZSO8XFcSszTDlaulDfiz
         KRRNg0XDo5X4QqUfJCl2DbFfcCLHA9IduCLO1g9aqbsTAWKtdmiryBKwcmgL0hRRlP4S
         rflBMr4GTzbpYdyRO8jeUCwIf+BbZ01+PPSsSulRCCnm2GuqORHp+GQ9xkD6ml61RbXn
         IOBBuzwQXJ28bX8QaHCydvA3FlMb8ljSAon4oB2BcroORfBoomG3dbCMmdcXXV1P6UpD
         kVND4t9irrQ9scwWsR19GtftfRzRSkyXbrIGDIylXnQQpny0miw0RZJRMmOj8wgxevWE
         sc2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816181; x=1798420981;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cvu47+ST/CupLYY4UQ1/j+gvdvCeymYwbjqfX9GnP80=;
        b=B/bwpREXyxefTRGsBU875N8+aFxCDSpO7tXbfy15x+/D05mmUcVJ1TDnDITZKAA7QY
         IM8v54kADjsuXxtQl0tBfT/Z+soTZX1UWNPpqMLuFr/67lwBXi6MFZlmve9OmOjXLbwO
         PX/Jk8Cushmn3HGH23wPKje9TNEP6yNJGnvkImXZzxtTS3LrK09ZURSnVuJFGeEaM1px
         4FMTbMgNLPwRQMAn8yI8ipL5EFntfmQmk+zHhPbUndcvxtOJEmsasPJ0ddr+p5Qm1TwA
         GNoZX+O7TahBoM2pCQ1yQq7fGX+o864kYdnLYAeA+cKDFWXUFoB6kN4V2t432mLi+IqF
         f65A==
X-Forwarded-Encrypted: i=1; AL+hErH/zOLXCAY1RpPuoKcg+gUlA8JZDJWFhqZnohI2ChKmL83j7cmzXUtPdMIplO4EA5I+ceFN2qU59SxiXw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFvwvj6qEvcPVkFLXrSrpNtB4ppiL4AWz/KRlQhoeu4gqhV/Xwn
	DKjnI1nTktuI88RR8OY1Gz8tCDOOyt9gs3lqJC7CgRn64mSg6pz7mSq6
X-Gm-Gg: AZFdTZe2xUTFDysGdDXSCri6YC1QTEgYqlPGiWgxbsPTTxEOwcaxhzjRVsaW2GRrXtH
	gbqUatj2bQGpVN5BPTGouhZ56GqoYHlZxENO3ykZD/g5tpeIHYg+W8jO8kvlmPMTpxtIRTChGSX
	cpNIVdTZSrbPJ4laPc59/ICMv52jMT99VbUyqvHMRESzp4NqTPeD3uKqNssj8kHCvjgUbyO1R54
	BJAq6eg6FVbQQAowgsuMKKmxCb6lWYg+hS19gnxBLxBc/nHdeL0zjZ7D5YITdBddo6uqHrO1CAT
	oAdgoAEEzO/vBCCX+41r0uG/lq60yfPquOK6gw52t9Lg1X8aN7NLDFuAL08Uov8pshyr1YYYt5P
	du03/+YddZEbcNaWnMVyHBhX/WEufa24BkbmLiE92XAZTrCdjG6nH591A1smgAk9lEpHZX9ByiL
	+qpFFZaXu8NI1RHEKy/7x7FNlLoGKOgjFVjhGV6hPfOgmkyCgfmbUZkvyTVsXDCGosIm41XtvBm
	YHY9D6PoWUXu5ceFzxvUZJ8WFuXXbdap3jUBTL/GaPsxxCrnTwyCbubUbfAtFZBM2RaZ67C6k9d
	MhSVn686KO+RQ1P91RQeKRoTiXSu3qRVfOQbSrM8ZmGPTm4/fALYsxZsMEM+XRyMlTEoITERGip
	0Qwe/vyWRPSRXxgw1Tf6fMaKVrbg2Og==
X-Received: by 2002:a05:622a:874f:20b0:55e:299d:411b with SMTP id d75a77b69052e-5606a51c612mr78332791cf.43.1797816181354;
        Sun, 20 Dec 2026 17:23:01 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a6824a1sm49543991cf.23.2026.12.20.17.23.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:23:01 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Dmitry Osipenko <digetx@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] media: tegra-vde: Fix m2m device use-after-free on unbind
Date: Mon, 21 Dec 2026 01:22:52 +0000
Message-ID: <20261221012253.23359-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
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

tegra_vde_v4l2_deinit() frees vde->m2m before it unregisters the device
nodes and destroys vde->wq. A decode in flight at unbind keeps running
on vde->wq, and tegra_decode_complete() then finishes the job on the
freed m2m device. The probe error path likewise frees vde->m2m while
/dev/videoN is still registered.

Unregister the device nodes first, suspend the m2m device so that no
new job is started, drain vde->wq, and only then release vde->m2m.

Found by static analysis.

Fixes: 24d5d2bafb46 ("media: staging: tegra-vde: Support V4L stateless video decoder API")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Depends on "media: tegra-vde: init m2m before registering the video device"
(https://lore.kernel.org/all/20261211152409.1718101-1-yuanfuxie@stu.pku.edu.cn/),
not yet merged.
The m2m core can still run job_work after v4l2_m2m_release(); that is a
core issue and not addressed here.
Compile-tested only.

 .../media/platform/nvidia/tegra-vde/v4l2.c    | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-vde/v4l2.c b/drivers/media/platform/nvidia/tegra-vde/v4l2.c
index f74b356be..0c54e782c 100644
--- a/drivers/media/platform/nvidia/tegra-vde/v4l2.c
+++ b/drivers/media/platform/nvidia/tegra-vde/v4l2.c
@@ -978,7 +978,7 @@ int tegra_vde_v4l2_init(struct tegra_vde *vde)
 						 MEDIA_ENT_F_PROC_VIDEO_DECODER);
 	if (err) {
 		dev_err(dev, "failed to register media controller: %d\n", err);
-		goto release_m2m;
+		goto unreg_video_device;
 	}
 
 	v4l2_info(&vde->v4l2_dev, "v4l2 device registered as /dev/video%d\n",
@@ -986,9 +986,9 @@ int tegra_vde_v4l2_init(struct tegra_vde *vde)
 
 	return 0;
 
-release_m2m:
-	v4l2_m2m_release(vde->m2m);
+unreg_video_device:
 	video_unregister_device(&vde->vdev);
+	v4l2_m2m_release(vde->m2m);
 unreg_v4l2:
 	v4l2_device_unregister(&vde->v4l2_dev);
 unreg_media_device:
@@ -1003,14 +1003,18 @@ int tegra_vde_v4l2_init(struct tegra_vde *vde)
 
 void tegra_vde_v4l2_deinit(struct tegra_vde *vde)
 {
+	media_device_unregister(&vde->mdev);
 	v4l2_m2m_unregister_media_controller(vde->m2m);
+	video_unregister_device(&vde->vdev);
+
+	/*
+	 * Stop new jobs from being started and wait for the running one,
+	 * whose completion work uses vde->m2m, before releasing it.
+	 */
+	v4l2_m2m_suspend(vde->m2m);
+	destroy_workqueue(vde->wq);
 	v4l2_m2m_release(vde->m2m);
 
-	video_unregister_device(&vde->vdev);
 	v4l2_device_unregister(&vde->v4l2_dev);
-
-	media_device_unregister(&vde->mdev);
 	media_device_cleanup(&vde->mdev);
-
-	destroy_workqueue(vde->wq);
 }
-- 
2.34.1

