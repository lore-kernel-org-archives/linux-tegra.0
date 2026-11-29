Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.84.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795972517;
	b=tPTwBm8saF/1faznsmBvlvTgkFHaVnaTQ4hOwA7SUUaEzYl7pYVgI/J0xkDF2WSmMBHl
	 rOszXJWVUpX4M+EFr1m+DY8O4GJ+K4X2q+FCtSznvhrXkZoyjxkni0uSPN5WtoZ4amUH2
	 eJ41HBjC0+2fJ0AV/kJlUXS7buqy7fP89cFLZuEKg8de9TquyrhMtitSAKffXfR+TC4cQ
	 2H0eAKJA6AbBp2v8ScmA/MGjdvcBFM+9nh3tbPsZl9AwAE3ZilbZcPjpBQQsVL9KCwMig
	 rdb9fEjli4/xVNJKfXIWpbwqknHnaLL7nnLFnWnCjdjfUoA3UtyYlwBMuKSxcF1nobQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795972517;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:
	 X-Mailer:X-Report-Abuse:Feedback-ID:X-smtpcorp-track:From:To:Cc:
	 Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=VPrnLSbwzk3CsP7DeAb5lcEPbebmvAn1EMJikD7j01Y=;
	b=D6dt0q8Qq7/AR2lOooYMrSVpoJTCnLQ/19tKAOWwAlwhVAQbCXy/Cr8w1eCx1cBjcQIK
	 j0//ZsfF1J9M81fHK+3CAuRjmvFD28XSsP4DqPoeGtD9SkITdVdtK1bvlNR1G5ujVW4hH
	 Juz8CtdLeZpmqKUOWhlvgyrHwXO4YuUQXEl0AtdRq/m1RDPfI6jx70j1ROfYRT0xt4PMf
	 fVFraOLA0x/CiQinCDm47hFUGET8ffqYqP0FMLtiS+4CrtXZU9kHmW4kVsO+lAZpY9zHm
	 R1OJgzD1Itp42u3haBS4jxg/KxDuZq8gZsiKZsPkYs7E0WtVAJE6TSWUC9/JdPa+GiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fkr.dev;
	spf=pass smtp.mailfrom=em1020969.fkr.dev;
	dkim=pass header.d=fkr.dev header.i=@fkr.dev header.a=rsa-sha256 header.s=s1020969 header.b=RLUtMz4z;
	dkim=pass header.d=fkr.dev header.i=@fkr.dev header.a=rsa-sha256 header.s=default header.b=IORpXDeX;
	arc=none smtp.remote-ip=158.120.84.197
Received: from e3i197.smtp2go.com (e3i197.smtp2go.com [158.120.84.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0090606A325
	for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 17:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0090606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fkr.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1020969.fkr.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fkr.dev header.i=@fkr.dev header.a=rsa-sha256 header.s=s1020969 header.b=RLUtMz4z;
	dkim=pass (2048-bit key, unprotected) header.d=fkr.dev header.i=@fkr.dev header.a=rsa-sha256 header.s=default header.b=IORpXDeX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fkr.dev;
 i=@fkr.dev; q=dns/txt; s=s1020969; t=1795972508; h=from : subject : to
 : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=VPrnLSbwzk3CsP7DeAb5lcEPbebmvAn1EMJikD7j01Y=;
 b=RLUtMz4z/rjgFGmLx4e0YeSFVmPVDqXQdU7nzYni5rkMAoQLIiqy45UyNZRrXoiQKfpxO
 rPFgNlgPGx+M3GHJZCObStKChsVWkdkZTOGuGl6YIjVMKN7rzVpQVIrOiX3UgaYfg2wplSo
 BTv1o8g3NeWfETCwwQrvmKHokafwynhIQdsUBFvMBSnxS4UhoYktHmnscFjGE4TIWmLb3e3
 FlDtK+Yp4qH4yqDZ2mTsnHP2yx6bUC9YY65BONyVwb3YTGZLp5Ka/UGeygBlTOGRqZY1s/Y
 RnKE3WNzx+9kCTRepxUSES6aS+4qTgbJJ8SjcMJ1b/xNo27N2IoDn25B8D2Q==
Received: from [10.244.246.9] (helo=fkr.dev)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.1)
	(envelope-from <florian.krischer@fkr.dev>)
	id 1xXiTQ-AIkwcC8nQFy-VHEY;
	Sun, 29 Nov 2026 17:14:01 +0000
DKIM-Signature: a=rsa-sha256; bh=VPrnLSbwzk3CsP7DeAb5lcEPbebmvAn1EMJikD7j01Y=; c=relaxed/relaxed; d=fkr.dev;
 h=Subject:Subject:Sender:To:To:Cc:Cc:From:From:Date:Date:MIME-Version:MIME-Version:Content-Type:Content-Transfer-Encoding:Content-Transfer-Encoding:Reply-To:In-Reply-To:Message-Id:Message-Id:References:Autocrypt:Openpgp;
 i=@fkr.dev; s=default; t=1795972439; v=1; x=1796404439;
 b=IORpXDeXUrBPl/+i5sQfbseIg2mdiStbgdKknAXQyR1LrJVH2W1Dy8aJNQ0Hd9IwRaVPZYGE
 17surP9iHuz+LHbD/XA2ghM2AEYahlppBWc28EWBgff5XJ6dKadPqEbrAlRFOOudTTLrC2Xnz/k
 fph4nG1truucE+ul2F6iVAvj9icxoMGPD0/k4EAtI7GjJb9BfiBSnopDKkcEOyemGa7P0TivPBh
 fRVMzOTubMV7Kz5cokvEm4oEKKxSGtHZ8bfejf23Xmh3hY/2AeHm0aACOU39CGHgBst5jLQCs6M
 QK2vYPc6Glp0Fd7C/yfg7YXOGGE+qrLDm75z2EX4X5yWg==
Received: by fkr.dev (envelope-sender <florian.krischer@fkr.dev>) with
 ESMTPS id 02711cb3; Sun, 29 Nov 2026 17:13:59 +0000
X-Mailer: git-send-email 2.56.1
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1020969m:1020969amTSgpp:1020969soYNE20OGN
X-smtpcorp-track: HtaWrUxn1UMj.kz7FhFmSDrCq.vq7UEgwjVrT
From: Florian Krischer <florian.krischer@fkr.dev>
To: Dmitry Osipenko <digetx@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: tegra-vde: fix mutex ownership across decode completion
Date: Sun, 29 Nov 2026 18:13:58 +0100
Message-ID: <20261129171358.3664181-1-florian.krischer@fkr.dev>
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

VDE starts a mem2mem decode while holding vde->lock in the job callback,
but tegra_decode_complete() runs in a workqueue and releases it through
tegra_vde_decode_abort(). Unlocking a mutex from a different task violates
mutex ownership and triggers a DEBUG_MUTEXES warning.

Use a binary semaphore for decode and system-sleep serialization so the
completion worker can release it. Return the semaphore if forced runtime
suspend fails, allowing later decode or suspend operations to proceed.

Fixes: 24d5d2bafb46 ("media: staging: tegra-vde: Support V4L stateless video decoder API")
Signed-off-by: Florian Krischer <florian.krischer@fkr.dev>
---
 drivers/media/platform/nvidia/tegra-vde/h264.c |  6 +++---
 drivers/media/platform/nvidia/tegra-vde/vde.c  | 10 ++++++----
 drivers/media/platform/nvidia/tegra-vde/vde.h  |  3 ++-
 3 files changed, 11 insertions(+), 8 deletions(-)

Build-tested for ARM with W=1 against media-committers/next.
On ASUS SL101 with DEBUG_MUTEXES, the baseline and patched v7.4-rc4
kernels each completed 3/3 60-frame H.264 decodes with identical output
hashes. The baseline logged the cross-task mutex warning; the patched
kernel did not.
The patched kernel also completed one LP1 suspend/resume cycle; all
three post-resume decodes matched the baseline hashes.

Thanks for taking a look.

diff --git a/drivers/media/platform/nvidia/tegra-vde/h264.c b/drivers/media/platform/nvidia/tegra-vde/h264.c
index 2a2211671..f4e1ac8f4 100644
--- a/drivers/media/platform/nvidia/tegra-vde/h264.c
+++ b/drivers/media/platform/nvidia/tegra-vde/h264.c
@@ -539,7 +539,7 @@ static int tegra_vde_decode_begin(struct tegra_vde *vde,
 	unsigned int macroblocks_nb;
 	int err;
 
-	err = mutex_lock_interruptible(&vde->lock);
+	err = down_interruptible(&vde->lock);
 	if (err)
 		return err;
 
@@ -588,7 +588,7 @@ static int tegra_vde_decode_begin(struct tegra_vde *vde,
 	pm_runtime_put_autosuspend(dev);
 
 unlock:
-	mutex_unlock(&vde->lock);
+	up(&vde->lock);
 
 	return err;
 }
@@ -613,7 +613,7 @@ static void tegra_vde_decode_abort(struct tegra_vde *vde)
 
 	pm_runtime_put_autosuspend(dev);
 
-	mutex_unlock(&vde->lock);
+	up(&vde->lock);
 }
 
 static int tegra_vde_decode_end(struct tegra_vde *vde)
diff --git a/drivers/media/platform/nvidia/tegra-vde/vde.c b/drivers/media/platform/nvidia/tegra-vde/vde.c
index c3097085a..c4f953e67 100644
--- a/drivers/media/platform/nvidia/tegra-vde/vde.c
+++ b/drivers/media/platform/nvidia/tegra-vde/vde.c
@@ -333,7 +333,7 @@ static int tegra_vde_probe(struct platform_device *pdev)
 
 	INIT_LIST_HEAD(&vde->map_list);
 	mutex_init(&vde->map_lock);
-	mutex_init(&vde->lock);
+	sema_init(&vde->lock, 1);
 	init_completion(&vde->decode_completion);
 
 	err = tegra_vde_iommu_init(vde);
@@ -431,11 +431,13 @@ static __maybe_unused int tegra_vde_pm_suspend(struct device *dev)
 	struct tegra_vde *vde = dev_get_drvdata(dev);
 	int err;
 
-	mutex_lock(&vde->lock);
+	down(&vde->lock);
 
 	err = pm_runtime_force_suspend(dev);
-	if (err < 0)
+	if (err < 0) {
+		up(&vde->lock);
 		return err;
+	}
 
 	return 0;
 }
@@ -449,7 +451,7 @@ static __maybe_unused int tegra_vde_pm_resume(struct device *dev)
 	if (err < 0)
 		return err;
 
-	mutex_unlock(&vde->lock);
+	up(&vde->lock);
 
 	return 0;
 }
diff --git a/drivers/media/platform/nvidia/tegra-vde/vde.h b/drivers/media/platform/nvidia/tegra-vde/vde.h
index abac0221d..2e013c4f0 100644
--- a/drivers/media/platform/nvidia/tegra-vde/vde.h
+++ b/drivers/media/platform/nvidia/tegra-vde/vde.h
@@ -13,6 +13,7 @@
 #include <linux/iova.h>
 #include <linux/list.h>
 #include <linux/mutex.h>
+#include <linux/semaphore.h>
 #include <linux/types.h>
 #include <linux/workqueue.h>
 
@@ -102,7 +103,7 @@ struct tegra_vde {
 	void __iomem *vdma;
 	void __iomem *frameid;
 	struct device *dev;
-	struct mutex lock;
+	struct semaphore lock;
 	struct mutex map_lock;
 	struct list_head map_list;
 	struct reset_control *rst;

base-commit: fb8b2c10a588f1384b98280b1c32307da9db4747
