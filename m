Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144174;
	b=RgLNjYkrAGm3SdL0Q260AHa3XB0rDfi+dATvNTNBhHfik4oVBBBCViOJOptAcNjvlDVC
	 bZ21hQ9A+7kZKpsIpQoMZYE8J23dgbxxkNMgPcff/plD7+u+deyQSs50b7JPCmfcTCWH3
	 Eyk7gYS3soWgQLKjyBEU4sBcYCQ4lbtq/IW9sIhNi0JowT4QgIzceOvS8hSIi9Q+ozIw/
	 O1F3HIu4j51u+3sd/GBg30tw1v3rLVMxYwyrJ3WS1K7UTWN+C6zUrho+v0B2RzI5EhdPo
	 8QSGMh//nNXYPu3D29pQ7mZa51mvjdNgYCb14Po4qEd0jLw1PvBI7sPZqYSaP6g98qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Reply-To:Content-Transfer-Encoding;
	bh=cjiSN+uBFkCsgRLyH7ppP5iGGRRWDqqhLkzjR52jXfk=;
	b=NbOo1931aQc9fS1jE5Z/DHZV9iHtXePDQfb4rDyDrbXVG7R832cOoR4EGaNnZ5lryhfk
	 IWEWE1+bkH6Cf4QLauN1LMIuiimpUpW8LP21SNfLaE7B4kl+3dDnvvFng3qR+PMurThsu
	 i+YGqD7RuxwMGKH7nQzEwx64tYJR3g9An+wlWHQeTxi3bXwsDKl7KXyqkeoSrdDV9j5L6
	 rOLJuwNixSeyG6GtMDPfHKbvlbKDwEH2OF0JoVTIxXfeiJmDpqKvt4iXDbn4zeRcPS+Bb
	 NEB20k/ffEn7X9iB/u3FaHmXA7E6km4ffBF+iu8JU9ShMuALlMV3l4iG1+f3lhcFwUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rUK/rPav";
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC6E6606A325
	for <linux-tegra@vger.kernel.org>; Tue,  1 Dec 2026 16:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC6E6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUK/rPav
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c50d3ac6b51so2160544366b.1
        for <linux-tegra@vger.kernel.org>; Tue, 01 Dec 2026 08:56:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796144172; x=1796748972; darn=vger.kernel.org;
        h=content-transfer-encoding:reply-to:content-type:mime-version
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cjiSN+uBFkCsgRLyH7ppP5iGGRRWDqqhLkzjR52jXfk=;
        b=rUK/rPav81X7vC6l4V3wEubwTiXQbp6O/SBgqYpwqVvUwhbSGymWeQB1ZQBPrPQUkE
         xwLNiXbVDUXvn9vuXOVbmP00V965kcKEFnwuSUB7ltl2cVxbkaBB1mYsIOaMLui+P0a4
         TdwZeGWtubk6tC2Wn10sXy/T8tpUNvFlExGt2Mdp21A8tBRLVQhFSpiAF+NMen1qYB1n
         Y0jUE2ETpZ7y5+VJywXy06pyY8TP3AKyFcsZ9wyuxXHANgqi+0lj0q72LjAbJZFHzZjj
         W8i1sAL9oDrl4bX4eZvfXDObWcp8mt5OOUpZ9VQ98QQUYUdY0LGTyRNaLZ6OURef3DPI
         0z7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144172; x=1796748972;
        h=content-transfer-encoding:reply-to:content-type:mime-version
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cjiSN+uBFkCsgRLyH7ppP5iGGRRWDqqhLkzjR52jXfk=;
        b=jpYag6gdjwHywEd+TmpSlHALZcrJkVpGuyIm2QeztJh9oegni/kyqvv5vMsbIB1giD
         zVWFC757t0CK2bJvMsm2prtvf/zxMp7j2uyhm4EEstClK7hjCaHcLD7aSxZ4r+e1/bld
         3D6C7ghBVSw9SXUUcED6r1ANhDl/nZzLudxzOoWSY+ttg0VfoYsZ9iXAvnng5MF5P5kR
         pXeXg1ATwOJt+3x3Qx5Qip8Q/kuPmbpte0NRhUnC5/Oh8PNTvU9Qp2BsnKFGDPfMQ4Cc
         iMruPUamrP+cdQ+LH8JryNFb4fjnORJrGDms78JHJ6K4DAI4N5Q4w8VTndW9SsJK9Tet
         nAjw==
X-Forwarded-Encrypted: i=1; AL+hErGmrcVtNTKq4VYthy5QdGl/ay1V6f5f9k2p7KmEUcyms8lVSTtgixS/iDpEmAA/xcsa7GYfOZNCR7622g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+XGkdK2LTPrl8a64HDmCi749fWV1gAINiXK7QAvmM//nVamOkz
	/bL5YR2H1wRzNlRxI1I9CrRGyMlXl2pjduX/W2Hav7RedaCeTqOSbYcorQ1ZjFSjy9A=
X-Gm-Gg: AZFdTZchHpj+m/8ahfNtkYevUAdyFf+H8Yj9PH2Lt6FEXRVIJW2tPqFcjNwLFM9JUKU
	0Myld2G6JSQ6desjDIolJwg8kwrJ5wLoLS1NKs6Ge9+gUIQYKAhm7f84y9c3IeISQX/mQzCQdLN
	tN3nUjOj+XD3JWmTHsg+2ZHf315yB/Q1z2ayeaZV2W9ajwAp03gr4h8+G9gM+oaDsvTrCOvSyBf
	bJBFtvyBNua19dIIZ7DoQDIgM1g/50Y7jA7n7x3ClMuPbS1fJxOeDEXNqybdZ2nkMWzOclcTADd
	ipd846+jEa1m3ZkmSdmu9nVi5N1cjSfZXmrH0RchZmWl1yGCImvbLrEWJrlX/XtGU2+8VR2LJo2
	p6RX15Ku510yRvoQ2mL/XxO0sSzkZsvbXnQCS1hAyD1M8SjedMxlY7AisCqFDNL/bEG2FPGlsK+
	aBLf2QLafDQT55pTeSleIIhPaz2Mo/rPc3FgzYPS89PArcQvbg/01wVb4vlhAYuQ4zcY/r+QAxi
	WYyle0NRNSWgtNkcHUeU9n1CU8iwTWPUx+5AhiWy2s9sAJ1q5b8I4/AYci+09OJ4ii93xeiNs+C
	noDjH77Np7kH3oFnIkcyBCR5tgYcVFrN8oRzpV7shw==
X-Received: by 2002:a05:600c:4e0b:b0:49e:65f2:db64 with SMTP id 5b1f17b1804b1-4bb887fb66cmr809792195e9.5.1796144161813;
        Tue, 01 Dec 2026 08:56:01 -0800 (PST)
Received: from able.fritz.box ([2a00:e180:1569:5700:1d1c:92af:1a9a:bf62])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1616222505e9.14.2026.12.01.08.56.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:56:01 -0800 (PST)
From: "=?UTF-8?q?Christian=20K=C3=B6nig?=" <ckoenig.leichtzumerken@gmail.com>
X-Google-Original-From: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
To: boris.brezillon@collabora.com,
	tursulin@ursulin.net,
	phasta@mailbox.org,
	dakr@kernel.org,
	erhan.bilgili@gmail.com,
	sumit.semwal@linaro.org,
	alessio.belle@imgtec.com,
	luigi.santivetti@imgtec.com,
	thierry.reding@kernel.org,
	mperttunen@nvidia.com,
	kraxel@redhat.com,
	gurchetansingh@chromium.org
Cc: dri-devel@lists.freedesktop.org,
	imagination@lists.freedesktop.org,
	linux-tegra@vger.kernel.org,
	virtualization@lists.linux.dev
Subject: [PATCH] dma-buf: improve robustness of dma_fence_unwrap_for_each
Date: Tue,  1 Dec 2026 17:55:59 +0100
Message-ID: <20261201165600.9415-1-christian.koenig@amd.com>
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
Content-Type: text/plain; charset=UTF-8
Reply-To: christian.koenig@amd.com
Content-Transfer-Encoding: 8bit

The macro dma_fence_unwrap_for_each() is used to deep dive into fences in
chain and array containers.

To guarantee correct functionality it does this by keeping a reference to
chain elements in the iterator structure. But so far there was no well
defined cleanup procedure for the iterator when breaking out of the loop
early.

Some code implemented dropping the reference manually, but Erhan now found
another issue in an error path in amdgpu.

Fix this for good, provide a proper cleanup function which is
automatically used with a guard and remove the workarounds spread around
in the calling code.

Signed-off-by: Christian König <christian.koenig@amd.com>
Reported-by: Erhan Bilgili <erhan.bilgili@gmail.com>
---
 drivers/dma-buf/dma-buf.c                     |  5 +-
 drivers/dma-buf/dma-fence-unwrap.c            | 58 ++++++++++++-------
 drivers/dma-buf/st-dma-fence-unwrap.c         | 27 +++------
 drivers/dma-buf/sync_file.c                   |  5 +-
 .../gpu/drm/amd/amdgpu/amdgpu_userq_fence.c   |  6 +-
 drivers/gpu/drm/imagination/pvr_sync.c        | 14 ++---
 drivers/gpu/drm/tegra/submit.c                |  6 +-
 drivers/gpu/drm/virtio/virtgpu_submit.c       |  7 +--
 include/linux/dma-fence-unwrap.h              | 35 ++++++-----
 9 files changed, 79 insertions(+), 84 deletions(-)

diff --git a/drivers/dma-buf/dma-buf.c b/drivers/dma-buf/dma-buf.c
index 5c6957f8839a8..098d22d1a628d 100644
--- a/drivers/dma-buf/dma-buf.c
+++ b/drivers/dma-buf/dma-buf.c
@@ -494,7 +494,6 @@ static long dma_buf_import_sync_file(struct dma_buf *dmabuf,
 	struct dma_buf_import_sync_file arg;
 	struct dma_fence *fence, *f;
 	enum dma_resv_usage usage;
-	struct dma_fence_unwrap iter;
 	unsigned int num_fences;
 	int ret = 0;
 
@@ -515,7 +514,7 @@ static long dma_buf_import_sync_file(struct dma_buf *dmabuf,
 						   DMA_RESV_USAGE_READ;
 
 	num_fences = 0;
-	dma_fence_unwrap_for_each(f, &iter, fence)
+	dma_fence_unwrap_for_each(f, fence)
 		++num_fences;
 
 	if (num_fences > 0) {
@@ -523,7 +522,7 @@ static long dma_buf_import_sync_file(struct dma_buf *dmabuf,
 
 		ret = dma_resv_reserve_fences(dmabuf->resv, num_fences);
 		if (!ret) {
-			dma_fence_unwrap_for_each(f, &iter, fence)
+			dma_fence_unwrap_for_each(f, fence)
 				dma_resv_add_fence(dmabuf->resv, f, usage);
 		}
 
diff --git a/drivers/dma-buf/dma-fence-unwrap.c b/drivers/dma-buf/dma-fence-unwrap.c
index 120fe0c2a75af..18a65e89d59eb 100644
--- a/drivers/dma-buf/dma-fence-unwrap.c
+++ b/drivers/dma-buf/dma-fence-unwrap.c
@@ -15,51 +15,66 @@
 #include <linux/sort.h>
 
 /* Internal helper to start new array iteration, don't use directly */
-static struct dma_fence *
-__dma_fence_unwrap_array(struct dma_fence_unwrap *cursor)
+static void __dma_fence_unwrap_array(struct dma_fence_unwrap *cursor,
+				     struct dma_fence **fence)
 {
 	cursor->array = dma_fence_chain_contained(cursor->chain);
 	cursor->index = 0;
-	return dma_fence_array_first(cursor->array);
+	*fence = dma_fence_array_first(cursor->array);
 }
 
 /**
  * dma_fence_unwrap_first - return the first fence from fence containers
  * @head: the entrypoint into the containers
- * @cursor: current position inside the containers
+ * @fence: pointer to the resulting fence
  *
  * Unwraps potential dma_fence_chain/dma_fence_array containers and return the
- * first fence.
+ * initialized cursor structure.
  */
-struct dma_fence *dma_fence_unwrap_first(struct dma_fence *head,
-					 struct dma_fence_unwrap *cursor)
+struct dma_fence_unwrap dma_fence_unwrap_first(struct dma_fence *head,
+					       struct dma_fence **fence)
 {
-	cursor->chain = dma_fence_get(head);
-	return __dma_fence_unwrap_array(cursor);
+	struct dma_fence_unwrap tmp;
+
+	tmp.chain = dma_fence_get(head);
+	__dma_fence_unwrap_array(&tmp, fence);
+	return tmp;
 }
 EXPORT_SYMBOL_GPL(dma_fence_unwrap_first);
 
 /**
  * dma_fence_unwrap_next - return the next fence from a fence containers
  * @cursor: current position inside the containers
+ * @fence: pointer to the resulting fence
  *
- * Continue unwrapping the dma_fence_chain/dma_fence_array containers and return
- * the next fence from them.
+ * Continue unwrapping the dma_fence_chain/dma_fence_array containers and update
+ * the pointer to the resulting fence.
  */
-struct dma_fence *dma_fence_unwrap_next(struct dma_fence_unwrap *cursor)
+void dma_fence_unwrap_next(struct dma_fence_unwrap *cursor,
+			   struct dma_fence **fence)
 {
-	struct dma_fence *tmp;
-
 	++cursor->index;
-	tmp = dma_fence_array_next(cursor->array, cursor->index);
-	if (tmp)
-		return tmp;
+	*fence = dma_fence_array_next(cursor->array, cursor->index);
+	if (*fence)
+		return;
 
 	cursor->chain = dma_fence_chain_walk(cursor->chain);
-	return __dma_fence_unwrap_array(cursor);
+	__dma_fence_unwrap_array(cursor, fence);
 }
 EXPORT_SYMBOL_GPL(dma_fence_unwrap_next);
 
+/**
+ * dma_fence_unwrap_cleanup - cleanup the cursor should we exit early
+ * @cursor: current position inside the containers
+ *
+ * Drop the fence reference inside the cursor should we exit the unwrap loop
+ * early.
+ */
+void dma_fence_unwrap_cleanup(struct dma_fence_unwrap *cursor)
+{
+	dma_fence_put(cursor->chain);
+}
+EXPORT_SYMBOL_GPL(dma_fence_unwrap_cleanup);
 
 static int fence_cmp(const void *_a, const void *_b)
 {
@@ -119,8 +134,7 @@ EXPORT_SYMBOL_GPL(dma_fence_dedup_array);
 
 /* Implementation for the dma_fence_merge() marco, don't use directly */
 struct dma_fence *__dma_fence_unwrap_merge(size_t num_fences,
-					   struct dma_fence **fences,
-					   struct dma_fence_unwrap *iter)
+					   struct dma_fence **fences)
 {
 	struct dma_fence *tmp, *unsignaled = NULL, **array;
 	struct dma_fence_array *result;
@@ -130,7 +144,7 @@ struct dma_fence *__dma_fence_unwrap_merge(size_t num_fences,
 	count = 0;
 	timestamp = ns_to_ktime(0);
 	for (i = 0; i < num_fences; ++i) {
-		dma_fence_unwrap_for_each(tmp, &iter[i], fences[i]) {
+		dma_fence_unwrap_for_each(tmp, fences[i]) {
 			if (!dma_fence_is_signaled(tmp)) {
 				dma_fence_put(unsignaled);
 				unsignaled = dma_fence_get(tmp);
@@ -164,7 +178,7 @@ struct dma_fence *__dma_fence_unwrap_merge(size_t num_fences,
 
 	count = 0;
 	for (i = 0; i < num_fences; ++i) {
-		dma_fence_unwrap_for_each(tmp, &iter[i], fences[i]) {
+		dma_fence_unwrap_for_each(tmp, fences[i]) {
 			if (!dma_fence_is_signaled(tmp)) {
 				array[count++] = dma_fence_get(tmp);
 			} else {
diff --git a/drivers/dma-buf/st-dma-fence-unwrap.c b/drivers/dma-buf/st-dma-fence-unwrap.c
index c5353b36f0e4a..e754133afbdf7 100644
--- a/drivers/dma-buf/st-dma-fence-unwrap.c
+++ b/drivers/dma-buf/st-dma-fence-unwrap.c
@@ -117,7 +117,6 @@ static void test_sanitycheck(struct kunit *test)
 static void test_unwrap_array(struct kunit *test)
 {
 	struct dma_fence *fence, *f1, *f2, *array;
-	struct dma_fence_unwrap iter;
 
 	f1 = mock_fence();
 	KUNIT_ASSERT_NOT_NULL(test, f1);
@@ -136,7 +135,7 @@ static void test_unwrap_array(struct kunit *test)
 	array = mock_array(2, f1, f2);
 	KUNIT_ASSERT_NOT_NULL(test, array);
 
-	dma_fence_unwrap_for_each(fence, &iter, array) {
+	dma_fence_unwrap_for_each(fence, array) {
 		if (fence == f1) {
 			f1 = NULL;
 		} else if (fence == f2) {
@@ -155,7 +154,6 @@ static void test_unwrap_array(struct kunit *test)
 static void test_unwrap_chain(struct kunit *test)
 {
 	struct dma_fence *fence, *f1, *f2, *chain;
-	struct dma_fence_unwrap iter;
 
 	f1 = mock_fence();
 	KUNIT_ASSERT_NOT_NULL(test, f1);
@@ -174,7 +172,7 @@ static void test_unwrap_chain(struct kunit *test)
 	chain = mock_chain(f1, f2);
 	KUNIT_ASSERT_NOT_NULL(test, chain);
 
-	dma_fence_unwrap_for_each(fence, &iter, chain) {
+	dma_fence_unwrap_for_each(fence, chain) {
 		if (fence == f1) {
 			f1 = NULL;
 		} else if (fence == f2) {
@@ -193,7 +191,6 @@ static void test_unwrap_chain(struct kunit *test)
 static void test_unwrap_chain_array(struct kunit *test)
 {
 	struct dma_fence *fence, *f1, *f2, *array, *chain;
-	struct dma_fence_unwrap iter;
 
 	f1 = mock_fence();
 	KUNIT_ASSERT_NOT_NULL(test, f1);
@@ -215,7 +212,7 @@ static void test_unwrap_chain_array(struct kunit *test)
 	chain = mock_chain(NULL, array);
 	KUNIT_ASSERT_NOT_NULL(test, chain);
 
-	dma_fence_unwrap_for_each(fence, &iter, chain) {
+	dma_fence_unwrap_for_each(fence, chain) {
 		if (fence == f1) {
 			f1 = NULL;
 		} else if (fence == f2) {
@@ -234,7 +231,6 @@ static void test_unwrap_chain_array(struct kunit *test)
 static void test_unwrap_merge(struct kunit *test)
 {
 	struct dma_fence *fence, *f1, *f2, *f3;
-	struct dma_fence_unwrap iter;
 
 	f1 = mock_fence();
 	KUNIT_ASSERT_NOT_NULL(test, f1);
@@ -255,7 +251,7 @@ static void test_unwrap_merge(struct kunit *test)
 		goto error_put_f2;
 	}
 
-	dma_fence_unwrap_for_each(fence, &iter, f3) {
+	dma_fence_unwrap_for_each(fence, f3) {
 		if (fence == f1) {
 			dma_fence_put(f1);
 			f1 = NULL;
@@ -280,7 +276,6 @@ static void test_unwrap_merge(struct kunit *test)
 static void test_unwrap_merge_duplicate(struct kunit *test)
 {
 	struct dma_fence *fence, *f1, *f2;
-	struct dma_fence_unwrap iter;
 
 	f1 = mock_fence();
 	KUNIT_ASSERT_NOT_NULL(test, f1);
@@ -293,7 +288,7 @@ static void test_unwrap_merge_duplicate(struct kunit *test)
 		goto error_put_f1;
 	}
 
-	dma_fence_unwrap_for_each(fence, &iter, f2) {
+	dma_fence_unwrap_for_each(fence, f2) {
 		if (fence == f1) {
 			dma_fence_put(f1);
 			f1 = NULL;
@@ -313,7 +308,6 @@ static void test_unwrap_merge_duplicate(struct kunit *test)
 static void test_unwrap_merge_seqno(struct kunit *test)
 {
 	struct dma_fence *fence, *f1, *f2, *f3, *f4;
-	struct dma_fence_unwrap iter;
 	u64 ctx[2];
 
 	ctx[0] = dma_fence_context_alloc(1);
@@ -346,7 +340,7 @@ static void test_unwrap_merge_seqno(struct kunit *test)
 		goto error_put_f3;
 	}
 
-	dma_fence_unwrap_for_each(fence, &iter, f4) {
+	dma_fence_unwrap_for_each(fence, f4) {
 		if (fence == f3 && f2) {
 			dma_fence_put(f3);
 			f3 = NULL;
@@ -382,7 +376,6 @@ static void test_dedup_empty(struct kunit *test)
 static void test_unwrap_merge_order(struct kunit *test)
 {
 	struct dma_fence *fence, *f1, *f2, *a1, *a2, *c1, *c2;
-	struct dma_fence_unwrap iter;
 
 	f1 = mock_fence();
 	KUNIT_ASSERT_NOT_NULL(test, f1);
@@ -419,7 +412,7 @@ static void test_unwrap_merge_order(struct kunit *test)
 	 */
 	a2 = dma_fence_unwrap_merge(a1, c2);
 
-	dma_fence_unwrap_for_each(fence, &iter, a2) {
+	dma_fence_unwrap_for_each(fence, a2) {
 		if (fence == f1) {
 			f1 = NULL;
 			if (!f2)
@@ -446,7 +439,6 @@ static void test_unwrap_merge_order(struct kunit *test)
 static void test_unwrap_merge_complex(struct kunit *test)
 {
 	struct dma_fence *fence, *f1, *f2, *f3, *f4, *f5;
-	struct dma_fence_unwrap iter;
 
 	f1 = mock_fence();
 	KUNIT_ASSERT_NOT_NULL(test, f1);
@@ -481,7 +473,7 @@ static void test_unwrap_merge_complex(struct kunit *test)
 		goto error_put_f4;
 	}
 
-	dma_fence_unwrap_for_each(fence, &iter, f5) {
+	dma_fence_unwrap_for_each(fence, f5) {
 		if (fence == f1) {
 			dma_fence_put(f1);
 			f1 = NULL;
@@ -510,7 +502,6 @@ static void test_unwrap_merge_complex(struct kunit *test)
 static void test_unwrap_merge_complex_seqno(struct kunit *test)
 {
 	struct dma_fence *fence, *f1, *f2, *f3, *f4, *f5, *f6, *f7;
-	struct dma_fence_unwrap iter;
 	u64 ctx[2];
 
 	ctx[0] = dma_fence_context_alloc(1);
@@ -563,7 +554,7 @@ static void test_unwrap_merge_complex_seqno(struct kunit *test)
 		goto error_put_f6;
 	}
 
-	dma_fence_unwrap_for_each(fence, &iter, f7) {
+	dma_fence_unwrap_for_each(fence, f7) {
 		if (fence == f1 && f4) {
 			dma_fence_put(f1);
 			f1 = NULL;
diff --git a/drivers/dma-buf/sync_file.c b/drivers/dma-buf/sync_file.c
index 2166bbdf7e4a4..51e4edb1f44e4 100644
--- a/drivers/dma-buf/sync_file.c
+++ b/drivers/dma-buf/sync_file.c
@@ -296,7 +296,6 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 				       unsigned long arg)
 {
 	struct sync_fence_info *fence_info = NULL;
-	struct dma_fence_unwrap iter;
 	struct sync_file_info info;
 	unsigned int num_fences;
 	struct dma_fence *fence;
@@ -310,7 +309,7 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 		return -EINVAL;
 
 	num_fences = 0;
-	dma_fence_unwrap_for_each(fence, &iter, sync_file->fence)
+	dma_fence_unwrap_for_each(fence, sync_file->fence)
 		++num_fences;
 
 	/*
@@ -335,7 +334,7 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 		return -ENOMEM;
 
 	num_fences = 0;
-	dma_fence_unwrap_for_each(fence, &iter, sync_file->fence) {
+	dma_fence_unwrap_for_each(fence, sync_file->fence) {
 		int status;
 
 		status = sync_fill_fence_info(fence, &fence_info[num_fences++]);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
index b7cebe392108f..e125d0580dae7 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
@@ -643,7 +643,6 @@ amdgpu_userq_wait_count_fences(struct drm_file *filp,
 			       struct drm_gem_object **gobj_read)
 {
 	int num_read_bo_handles, num_write_bo_handles;
-	struct dma_fence_unwrap iter;
 	struct dma_fence *fence, *f;
 	unsigned int num_fences = 0;
 	struct drm_exec exec;
@@ -663,7 +662,7 @@ amdgpu_userq_wait_count_fences(struct drm_file *filp,
 		if (r)
 			return r;
 
-		dma_fence_unwrap_for_each(f, &iter, fence)
+		dma_fence_unwrap_for_each(f, fence)
 			num_fences++;
 
 		dma_fence_put(fence);
@@ -758,7 +757,6 @@ amdgpu_userq_wait_return_fence_info(struct drm_device *dev, struct drm_file *fil
 	int num_read_bo_handles, num_write_bo_handles;
 	struct amdgpu_usermode_queue *waitq;
 	struct dma_fence **fences, *fence, *f;
-	struct dma_fence_unwrap iter;
 	int num_points, num_syncobj;
 	unsigned int num_fences = 0;
 	struct drm_exec exec;
@@ -784,7 +782,7 @@ amdgpu_userq_wait_return_fence_info(struct drm_device *dev, struct drm_file *fil
 		if (r)
 			goto free_fences;
 
-		dma_fence_unwrap_for_each(f, &iter, fence) {
+		dma_fence_unwrap_for_each(f, fence) {
 			r = amdgpu_userq_wait_add_fence(wait_info, fences,
 							&num_fences, f);
 			if (r) {
diff --git a/drivers/gpu/drm/imagination/pvr_sync.c b/drivers/gpu/drm/imagination/pvr_sync.c
index 936f840a52218..ef631008c8095 100644
--- a/drivers/gpu/drm/imagination/pvr_sync.c
+++ b/drivers/gpu/drm/imagination/pvr_sync.c
@@ -205,12 +205,11 @@ pvr_sync_signal_array_push_fences(struct xarray *array)
 static int
 pvr_sync_add_dep_to_job(struct drm_sched_job *job, struct dma_fence *f)
 {
-	struct dma_fence_unwrap iter;
 	u32 native_fence_count = 0;
 	struct dma_fence *uf;
 	int err = 0;
 
-	dma_fence_unwrap_for_each(uf, &iter, f) {
+	dma_fence_unwrap_for_each(uf, f) {
 		if (pvr_queue_fence_is_native(uf))
 			native_fence_count++;
 	}
@@ -219,14 +218,7 @@ pvr_sync_add_dep_to_job(struct drm_sched_job *job, struct dma_fence *f)
 	if (!native_fence_count)
 		return drm_sched_job_add_dependency(job, f);
 
-	dma_fence_unwrap_for_each(uf, &iter, f) {
-		/* There's no dma_fence_unwrap_stop() helper cleaning up the refs
-		 * owned by dma_fence_unwrap(), so let's just iterate over all
-		 * entries without doing anything when something failed.
-		 */
-		if (err)
-			continue;
-
+	dma_fence_unwrap_for_each(uf, f) {
 		if (pvr_queue_fence_is_native(uf)) {
 			struct drm_sched_fence *s_fence = to_drm_sched_fence(uf);
 
@@ -238,6 +230,8 @@ pvr_sync_add_dep_to_job(struct drm_sched_job *job, struct dma_fence *f)
 		} else {
 			err = drm_sched_job_add_dependency(job, dma_fence_get(uf));
 		}
+		if (err)
+			break;
 	}
 
 	dma_fence_put(f);
diff --git a/drivers/gpu/drm/tegra/submit.c b/drivers/gpu/drm/tegra/submit.c
index 5db37856db123..3d4db12a8c13f 100644
--- a/drivers/gpu/drm/tegra/submit.c
+++ b/drivers/gpu/drm/tegra/submit.c
@@ -353,14 +353,13 @@ static int submit_get_syncpt(struct tegra_drm_context *context, struct host1x_jo
 static int submit_handle_in_fence(struct tegra_drm_context *context, struct host1x *host1x,
 				  struct dma_fence *fence, u32 *num_waits)
 {
-	struct dma_fence_unwrap iter;
 	struct host1x *fence_host1x;
 	struct dma_fence *f;
 	int err = 0;
 
 	*num_waits = 0;
 
-	dma_fence_unwrap_for_each(f, &iter, fence) {
+	dma_fence_unwrap_for_each(f, fence) {
 		long wait_err;
 
 		if (err)
@@ -394,10 +393,9 @@ static int submit_handle_in_fence(struct tegra_drm_context *context, struct host
 
 static void submit_job_add_prefence(struct host1x_job *job, struct dma_fence *fence, u32 class)
 {
-	struct dma_fence_unwrap iter;
 	struct dma_fence *f;
 
-	dma_fence_unwrap_for_each(f, &iter, fence) {
+	dma_fence_unwrap_for_each(f, fence) {
 		u32 id, threshold;
 
 		if (dma_fence_is_signaled(f))
diff --git a/drivers/gpu/drm/virtio/virtgpu_submit.c b/drivers/gpu/drm/virtio/virtgpu_submit.c
index 6580ece658704..9771eff9b08ec 100644
--- a/drivers/gpu/drm/virtio/virtgpu_submit.c
+++ b/drivers/gpu/drm/virtio/virtgpu_submit.c
@@ -59,16 +59,13 @@ static int virtio_gpu_do_fence_wait(struct virtio_gpu_submit *submit,
 static int virtio_gpu_dma_fence_wait(struct virtio_gpu_submit *submit,
 				     struct dma_fence *fence)
 {
-	struct dma_fence_unwrap itr;
 	struct dma_fence *f;
 	int err;
 
-	dma_fence_unwrap_for_each(f, &itr, fence) {
+	dma_fence_unwrap_for_each(f, fence) {
 		err = virtio_gpu_do_fence_wait(submit, f);
-		if (err) {
-			dma_fence_put(itr.chain);
+		if (err)
 			return err;
-		}
 	}
 
 	return 0;
diff --git a/include/linux/dma-fence-unwrap.h b/include/linux/dma-fence-unwrap.h
index 7bfacdf79de21..1829e2a655b95 100644
--- a/include/linux/dma-fence-unwrap.h
+++ b/include/linux/dma-fence-unwrap.h
@@ -32,27 +32,33 @@ struct dma_fence_unwrap {
 	unsigned int index;
 };
 
-struct dma_fence *dma_fence_unwrap_first(struct dma_fence *head,
-					 struct dma_fence_unwrap *cursor);
-struct dma_fence *dma_fence_unwrap_next(struct dma_fence_unwrap *cursor);
+struct dma_fence_unwrap dma_fence_unwrap_first(struct dma_fence *head,
+					       struct dma_fence **fence);
+void dma_fence_unwrap_next(struct dma_fence_unwrap *cursor,
+			   struct dma_fence **fence);
+void dma_fence_unwrap_cleanup(struct dma_fence_unwrap *cursor);
+
+/* Helper for dma_fence_unwrap_for_each(). Internal use only. */
+#define __dma_fence_unwrap_for_each(fence, cursor, head)	\
+	for (struct dma_fence_unwrap cursor			\
+	     __cleanup(dma_fence_unwrap_cleanup)		\
+	     = dma_fence_unwrap_first(head, &(fence)); fence;	\
+	     dma_fence_unwrap_next(&cursor, &(fence)))
 
 /**
  * dma_fence_unwrap_for_each - iterate over all fences in containers
  * @fence: current fence
- * @cursor: current position inside the containers
  * @head: starting point for the iterator
  *
  * Unwrap dma_fence_chain and dma_fence_array containers and deep dive into all
  * potential fences in them. If @head is just a normal fence only that one is
  * returned.
  */
-#define dma_fence_unwrap_for_each(fence, cursor, head)			\
-	for (fence = dma_fence_unwrap_first(head, cursor); fence;	\
-	     fence = dma_fence_unwrap_next(cursor))
+#define dma_fence_unwrap_for_each(fence, head) \
+	__dma_fence_unwrap_for_each(fence, __UNIQUE_ID(cursor), head)
 
 struct dma_fence *__dma_fence_unwrap_merge(size_t num_fences,
-					   struct dma_fence **fences,
-					   struct dma_fence_unwrap *cursors);
+					   struct dma_fence **fences);
 
 size_t dma_fence_dedup_array(struct dma_fence **array, size_t num_fences);
 
@@ -68,12 +74,11 @@ size_t dma_fence_dedup_array(struct dma_fence **array, size_t num_fences);
  * Returns NULL on memory allocation failure, a dma_fence object representing
  * all the given fences otherwise.
  */
-#define dma_fence_unwrap_merge(...)					\
-	({								\
-		struct dma_fence *__f[] = { __VA_ARGS__ };		\
-		struct dma_fence_unwrap __c[ARRAY_SIZE(__f)];		\
-									\
-		__dma_fence_unwrap_merge(ARRAY_SIZE(__f), __f, __c);	\
+#define dma_fence_unwrap_merge(...)				\
+	({							\
+		struct dma_fence *__f[] = { __VA_ARGS__ };	\
+								\
+		__dma_fence_unwrap_merge(ARRAY_SIZE(__f), __f);	\
 	})
 
 #endif
-- 
2.43.0

