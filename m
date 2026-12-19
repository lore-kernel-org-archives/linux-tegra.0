Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797710890;
	b=LDi5uond8HnCd6Uxij5o0op7WSUQGRTnYJD1IkjbpeePFzt4vu8Rfdg4Sn45bIF4ENis
	 v5GFVuFBH0AQ2VWQK7HxB32tYaliYeHHXuob7xwsxnh2nPEu4iPS4p55pH6xdKWg/ejVQ
	 gm+7BE+9/pXxD2FVFVjfdKNnkGwZapq+tlLd+PoyE+otMBbBP8kXa6B8SE8ScRW3r/cM3
	 qGWFEFMDptciDaA12FdjBtRXqvJKKq8xrWVzFDYBT4B3haRkgLvCZfuZvZxkhjA3O55TT
	 njUeebb5gA0/LbghuczPUrptMfJemiLtRS/DjmqQMrpe85PLFpysZM2tpwkN92jZiPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797710890;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=PzxKK86CGFT0UNuziXlClpehGT8b3hFmz/Wbx5oFCLQ=;
	b=qTIXbu/vpmjHCCx141yT4mLitDB3C7IwGK059rxDvrVrbSs9W0cyYHqmkYCbmPj9+BLe
	 nm8oIBasw86eRVxFgA4IAEsufOxtt65I6P+GTwbZIqn3rC7jhzydY88dktDyPE5cPkYzV
	 USCm614m18crudXJfTn2O/sVcwzkY9szbLZgqc6G0g6OOYpmyjgfs+r2OpKzeJnNtdqOK
	 wfd3Jm6MDTuJ5S7IOolH3jGAnKZx4jkOZOgEfSlnC6BDvUyo8O+UPl0VgpExw/xUePjd5
	 3K5CmYLMoXGf6gPYrT1KKsnwKKqz6tNvX9g6jVQwUgPuqQOhkAfTdEJu83Gb9PUUitA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VC8f7Pyd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BDAD606A32F;
	Sat, 19 Dec 2026 20:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VC8f7Pyd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797710889;
	b=Jh74UHu4v1iG6Nc7v3Dfp/ZPdEPsRadoQfVoU6T9eAIBlfif9LSixfMcWp1ZFm241nrj
	 93kxwdHetmi3oapNpSxWolvZlVMpvR6fPF0G8hbsG5xEOVRKux2w/IQ6IYdk5C4GwESgp
	 9S+CJE58D9AiG2O3WATKTxk9waECCrQyuGUNE3UpShYyaXJFkTAbMb311B/Sv+K7v7G+q
	 PmEld4+2aIny2JIizrmI8Hyu/T/HjKVAQ3n7zHEjPwC7cTIcbuBDiluySK68lZV7xqS3q
	 atBoeylbqAKa9Gu9YLbEvT1mC8Z7dhyV2+n3tuQUO4Qis883Xh8YnNUU+/w/W1GfltA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797710889;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=PzxKK86CGFT0UNuziXlClpehGT8b3hFmz/Wbx5oFCLQ=;
	b=nT6wOgC0NVP8mL6vT+4wHR1zI0mC/NVTrvAdiayBXaF1peOADmD2ynBsoLZAaaBJyGhO
	 RFb8dkKriNjS6WT8yiHFeyDLxM7hngTxIMjiMSw/qDynUqU7xe9wsg/cxajZSJLjB5Rzp
	 hKme+0wBzwvqCwqOIRAKISzUdi/CXwyqz2j5BMqGFy+ucb5clU4kzVqlCzVsn4/IEseHo
	 D3HnWn1Ftp8AxfJS8V+LaIpvtd4wNG3eE4ZpJG5VaY770Sub2RTMZ8gc9BGbGXTj6DREH
	 3MWlnXGJb1poNWOu5VJYKIGlWZ1n/d4dNN0YjxwRPQr+czzgK6M/lx5uTCWqGMNHuKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 44CC21F000D9;
	Sat, 19 Dec 2026 20:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797710889;
	bh=PzxKK86CGFT0UNuziXlClpehGT8b3hFmz/Wbx5oFCLQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=VC8f7PydsP1rpVOGR7bhJyzvLI7kZCPjF+yksE2TR9aqXdU9D9zrS9BqKDx3JgeC2
	 z4wnGFwAvkKtwrst9sYr4ULMudAfnMsWdii3pLmdmCRfqKDqUhktrAR6tkpBFOpESe
	 FVJ+K/CfR8aegDkHzbCBkkHeTT4zKbmbZJBgh6mc2eGyv6MoEe+gkiBxwz12moT7Uj
	 Zhmt4qwOuVVLA68JDCkOWNRWjSEc5+HW/sBjD5yaS3K36fV68/9Q0QnJ4HKnpg8qYD
	 s1gOntgFiESuHGe4Nu1FihUlFMjgtc1USI7eIYvfIBVjIEXdYc39mMJB6rJyL0I6u4
	 TKFm1D/4CqCYg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9AF9C559CB;
	Sat, 19 Dec 2026 20:08:08 +0000 (UTC)
From: Jerome Berclaz via B4 Relay <devnull+jerome.berclaz.proton.me@kernel.org>
Subject: [PATCH v2 0/5] media: tegra-vde: less cache maintenance, reject
 CABAC early
Date: Sat, 19 Dec 2026 12:07:57 -0800
Message-Id: <20261219-tegra-vde-fixes-v2-0-e76a84b80847@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ7CIBREr9L8td8AaWrrynuYLih8WkwsDSDRN
 NxdqGuXLzNvZodA3lKAa7ODp2SDdWsBcWpALXKdCa0uDIKJjnPRYaTZS0ya0Ng3BTSGBmXY0E+
 mh2Jtno6gSPfxx+E1PUjFOlMbiw3R+c9xmXjt/V9PHBka2cqL4lq0St0276Jbz0+CMef8BUoP9
 OjAAAAA
X-Change-ID: 20261126-tegra-vde-fixes-ffe9cf098bf8
To: Dmitry Osipenko <digetx@gmail.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
 Sergey Senozhatsky <senozhatsky@chromium.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 linux-media@vger.kernel.org, linux-tegra@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Jerome Berclaz <jerome.berclaz@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3449;
 i=jerome.berclaz@proton.me; s=2026-11; h=from:subject:message-id;
 bh=NHnYqVpJ5KQ91E0IDP8TbTP0kcu8abpW3e8IENMYNRo=;
 b=owGbwMvMwCVmvC9341tRgSLG02pJDNlqT1T5H86V2Fq+5Fu9xYRLa42/vVF9u1rI+CH7dEUZv
 wOat5dO6yhlYRDjYpAVU2RhbTBMnX+CLaBQf94hmDmsTCBDGLg4BWAieW4Mf+ViWbSbROtWPTm8
 jbni3e5TPa7KSZ0Ksk+m/VoZVNbgeYmR4c9THea8oKMCEQ/EGwLfri9P6nz7pPDYbJ3rs8y5Fsr
 kswMA
X-Developer-Key: i=jerome.berclaz@proton.me; a=openpgp;
 fpr=058031659FC80650712F9EC233BE6DB1ED151072
X-Endpoint-Received: by B4 Relay for jerome.berclaz@proton.me/2026-11 with
 auth_id=1658
X-Original-From: Jerome Berclaz <jerome.berclaz@proton.me>
Reply-To: jerome.berclaz@proton.me

These patches came out of getting hardware H.264 playback working well on a
Tegra30 device (Microsoft Surface RT) with mpv and FFmpeg's V4L2 request
hwaccel. The decoder sits behind the SMMU there, so buffers use
vb2_dma_sg_memops with cached pages, and cache maintenance turned out to be
the largest kernel cost of playback.

Patch 1 is a videobuf2-dma-sg fix that patch 3 depends on: new buffers
are zeroed through the CPU cache, and their first sync is skipped if
userspace passes V4L2_BUF_FLAG_NO_CACHE_CLEAN on the first QBUF, so dirty
lines could be written back over the decoded data. Patches 2 and 4 shrink
what gets cleaned for the bitstream (OUTPUT) buffers: a smaller default
size derived from the frame size, and cleaning only the bytes the
hardware reads instead of the whole buffer (FFmpeg allocates
width x height x 3/2, while a coded frame is usually a few KB). Patch 3
lets clients that never read decoded frames through the CPU skip the
capture-side sync with the existing cache hint flags, as the MediaTek
decoder already allows. Patch 5 rejects CABAC in try_ctrl, so that
setting the controls fails right away instead of the decode job failing
later. Userspace that ignores buffer error flags otherwise shows broken
frames.

Tested on the Surface RT with the same patches on a 7.3.1-based kernel
(720p/1080p H.264, mpv and GStreamer). On 720p playback, the v7/l2c210
cache maintenance functions had been about 21% of all CPU samples in the
decoding thread before patch 2. Build-tested on media/next for ARM
(tegra_defconfig, W=1), each patch individually.

A follow-up RFC will add CABAC, weighted prediction and High profile
support on Tegra30, by parsing slice headers in software. With it,
patch 5's check only remains for SoCs without that support.

These patches were developed with the help of an AI assistant;
I have reviewed them and tested them on the device.

---
Changes in v2:
- New patch 1: videobuf2-dma-sg syncs new buffers to the device when
  mapping them, so that a first QBUF with V4L2_BUF_FLAG_NO_CACHE_CLEAN
  cannot leave the dirty cache lines from __GFP_ZERO over decoded data
  (Sashiko review of v1).
- Patch 3: allow the cache hints only behind the SMMU; without it the
  buffers are write-combined dma-contig ones, and
  V4L2_MEMORY_FLAG_NON_COHERENT would hit a WARN in
  dma_alloc_noncontiguous() (Sashiko review of v1).
- Patch 5: the commit message and comment say that the driver, not the
  hardware, lacks CABAC support (the slice headers have to be parsed in
  software).
- Patches 2 and 4 unchanged.
- Link to v1: https://patch.msgid.link/20261126-tegra-vde-fixes-v1-0-fa4a7c1d24cc@proton.me

---
Jerome Berclaz (5):
      media: videobuf2-dma-sg: sync new buffers to the device when mapping them
      media: tegra-vde: size the bitstream buffer from the frame size
      media: tegra-vde: allow cache hints on the capture queue
      media: tegra-vde: clean only the used part of the bitstream buffer
      media: tegra-vde: reject CABAC in the H.264 PPS control

 drivers/media/common/videobuf2/videobuf2-dma-sg.c |  8 +--
 drivers/media/platform/nvidia/tegra-vde/v4l2.c    | 77 ++++++++++++++++++++++-
 2 files changed, 79 insertions(+), 6 deletions(-)
---
base-commit: b7ac871daee981f1963f632586ff9b9d898ce5dd
change-id: 20261126-tegra-vde-fixes-ffe9cf098bf8

Best regards,
--  
Jerome Berclaz <jerome.berclaz@proton.me>


