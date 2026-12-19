Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797718699;
	b=Hg50auA4PCnpclJxJJpBWa4MLKKu/YoGPfsNaJsShFLwA7s1snoE1dgDru4Z+jtvAt1U
	 KpTOiLv7ayEjlmpsSTRwJnzMadjrrC63xZbRHGQ1yLzBFEdMSJcz2tqZuJL0MgulpWa+P
	 eL0j7xlxjHQPl1m1LdYrtYQ1hX49x56H/StYYBj6zeyrjrXygAz6/Ihf6Lo7gQnbfWT7a
	 XCP1IoC8kh0rbQR8SxGDmaVzwWZxla/NFZP+X6KVqzAoYQrs4nuyAD+ux7RH8ZQdEs9pI
	 qELHCOg6Eki5MVcM42imbysgZxg9/iMXo5M4uO9qtMKCNe5/w2FOItZKDprK1ZkWq9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797718699;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=xDj7LoFK146t/NOhyT/cqZCX0asnRdCoqcWJ1ZKvrQ8=;
	b=mSusArl0hxt3attAYwnal7G+054QUF0MYWMt/cX0H7sY60sJKTgiBAwMk2jxRkxNxMNG
	 l6mVsXXwGR3YLPIT3xSu48xHnKMVnIjAdGZkM0IttPB+0QzJDRcbEwY5syZPZLf6Jn5Lp
	 zcTBruSYYFlqnqNMZAgNkCWhh97O+hw/l7QH1YIDggwFE1aXlFKvMGBMuh0qiSWgQ/ahp
	 wQjAZ4NNHwvl4AkJ8AxCmTTnOQgnwFlujGP0W+SKrp9HpNGXlECN9Qv5pVauh8FMYCgcP
	 T1NShvs+bhvunAw/ZreCveooHwk2d0SMxxV0PJmRms/zlLfrh76EHg9HPBSCctaf6Zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAXuw2Ld;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2518E606A32F;
	Sat, 19 Dec 2026 22:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAXuw2Ld
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797718698;
	b=nOX1x7iysuEokGVT43BGaNdAWdemu87VMBiiszGGwvZsO1XjNSFB+u4E6vaEtnzwqlxJ
	 S2uhdOkzJVzCJ0+wKccVxEXq9lubeVSQQ4VYqoioaGjOxQGvIvIhwCLES2h32VdDi90AM
	 TDhGP71BjwY9TDOZeuDgOaa2/Stj3hpzE58Ww8VqCNtqrYgz6lt9TwclDs2hEUIvFLnsq
	 lSvgJNA/VpwYkJB8jQcVodyO+LeOqCB0I9DvkCY3KTEavCK7a0Ddu5Nzv7ogblwoMuWqa
	 391XyPAsUF1QqpDOg1B8+j26/Axa1tNpW1QoWcEhVsMWvMR80Z3vEtsekhNXZEAxw1A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797718698;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=xDj7LoFK146t/NOhyT/cqZCX0asnRdCoqcWJ1ZKvrQ8=;
	b=HCHv4eCoLj4WMA09t1rrQByLTZjvEObJ7UiAHls1BJWp31lKUzw1XFBNYK6V6ZpU+AkR
	 CoJDh1JHd7y/Tp3xR1BNFa/uJb2vvYBNVwMsQxLbW+KWCn+X1TIHsugjq0k3NlQuh6bNz
	 OqFK0bEj8WvlyyQaiDP78q8UCO5QrnM1ZUDkAudNLJ6AOhMg4MXr0c56xin4b3U9Y9eal
	 1L1orvJdHflIjsP9lcV8DHLJT3boc586MeooGix2RYDV8JV0v3JDOOKU0Vges164el9vu
	 XBOCLFDjeZp8wjLjqXeeegGmZGoW0FD0r0HGjdNYrldt4xR5NeiqP/H0XcnBj02gE1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 16CDF1F000D9;
	Sat, 19 Dec 2026 22:18:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797718698;
	bh=xDj7LoFK146t/NOhyT/cqZCX0asnRdCoqcWJ1ZKvrQ8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=NAXuw2LdmgiA539lhI20BdFtcVNAqdyaMGZt3YWhKgxGMIJcWb6R+Y9qma3EyGymp
	 ped+gDo/ON9balc3oJXTfW0IX7dwDrm8B0vne+XURVUYQFirCZIs8xPG6EdyCTuVaI
	 WB7Geps51NVdz9H3AhArjLyjplCqJnEJ3uBONRCqgY+Crn60hhSmsDLj+L5QTPsLHu
	 amR3oClSWGxaMtAyq4/hKILGXsVnzthuqsXZD0LpLhOiH+JlbJ+ZFPMMRXLDd35ylf
	 GkAGpflWnu1Bp6ovGHUOe/+bWZTZOW2CGSF6/3A9zNojKPJivlxAuqLb8CZOsK2Fw8
	 6MvOXQmndTevA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 432C155A13;
	Sat, 19 Dec 2026 22:18:17 +0000 (UTC)
From: Jerome Berclaz via B4 Relay <devnull+jerome.berclaz.proton.me@kernel.org>
Subject: [PATCH v3 0/5] media: tegra-vde: less cache maintenance, reject
 CABAC early
Date: Sat, 19 Dec 2026 14:18:07 -0800
Message-Id: <20261219-tegra-vde-fixes-v3-0-4ea951c0f2e2@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ7CIBBFr9KwFgMjaakr72FcUDq0mFgaQKJpe
 nehLjQxLl/mvzcLCegtBnKsFuIx2WDdlOGwq4ge1TQgtX1mAgxqzqGmEQevaOqRGvvAQI3BVhv
 Wys5Ikq3Z43bI0vny5nDvrqhjyZTFaEN0/rm9TLzs/tcTp4waJVSjeQ9C69PsXXTT/oak1BN8f
 ODtrw/Zx6ZWUnSSSdF8++u6vgCqM6IeAAEAAA==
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
 linux-kernel@vger.kernel.org, 
 Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
 Jerome Berclaz <jerome.berclaz@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5384;
 i=jerome.berclaz@proton.me; s=2026-11; h=from:subject:message-id;
 bh=VlKW7Eqb0vNoNhPNUqzF/ymUDfBacWnc7qMzW+k/KEg=;
 b=owGbwMvMwCVmvC9341tRgSLG02pJDNnqTEuLZhSY7vP/4dgZffDUjIanB7qT6wsPK5b4VzTbv
 tuSZ3uro5SFQYyLQVZMkYW1wTB1/gm2gEL9eYdg5rAygQxh4OIUgIn0XGP4p5N35Y/mtqniNt2W
 nzuOZTjNE/F/VRfn21j89Y5Jr2laNSPDusr8pbrHPVaW1f+SLXtW7Cj7e9fuO09v+V+eH7b3r0E
 TNwA=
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

Patches 1 and 2 fix videobuf2, and patch 4 depends on patch 1: new
MMAP buffers are zeroed through the CPU cache, and their first sync for
the device is skipped if userspace passes V4L2_BUF_FLAG_NO_CACHE_CLEAN
on the first QBUF, so dirty lines can be written back over the data the
device writes. Patch 1 fixes videobuf2-dma-sg, patch 2 the non-coherent
buffers of videobuf2-dma-contig. Patch 3 shrinks the default size of the
bitstream (OUTPUT) buffers, which vb2 cleans in full on every QBUF, from
2 MiB to half a raw frame. Patch 4 lets clients that never read decoded
frames through the CPU skip the capture-side sync with the existing
cache hint flags, as the MediaTek decoder already allows. Patch 5
rejects CABAC in try_ctrl, so that setting the controls fails right away
instead of the decode job failing later. Userspace that ignores buffer
error flags otherwise shows broken frames.

Tested on the Surface RT with the same patches on a 7.3.1-based kernel
(720p/1080p H.264, mpv and GStreamer; v4l2-compliance, bit-exact clip
and conformance runs). Patch 2 is not exercised there: tegra-vde allows
cache hints only behind the SMMU, where it uses videobuf2-dma-sg. On
720p playback, the v7/l2c210 cache maintenance functions had been about
21% of all CPU samples in the decoding thread before patch 3.
Build-tested on media/next for ARM (tegra_defconfig, W=1), each patch
individually.

A follow-up RFC will add CABAC, weighted prediction and High profile
support on Tegra30, by parsing slice headers in software. With it,
patch 5's check only remains for SoCs without that support.

These patches were developed with the help of an AI assistant;
I have reviewed them and tested them on the device.

---
Changes in v3:
- Patch 1 reworked: the v2 version synced new buffers when mapping
  them, which on ARM32 (DMA_FROM_DEVICE = invalidate) discarded the
  zeroes and exposed stale memory through mmap(), and added a second
  sync for queues without cache hints. Map without a sync as before and
  ignore the hint on the first ->prepare() after the allocation instead.
  Fixes tag now points to dcf3bfe7c71d (Sashiko review of v2).
- New patch 2: the same fix for the non-coherent MMAP buffers of
  videobuf2-dma-contig.
- Patch 3: commit message said three quarters of a raw frame, it is
  half; sizeimage is now unsigned and capped at 8 MiB (a large request
  overflowed into a multi-GiB size); a resolution change with OUTPUT
  buffers allocated keeps their sizeimage (Sashiko review of v2).
- Dropped v2 patch 4 ("clean only the used part of the bitstream
  buffer"): it synced scatterlist segments with dma_sync_single_*() and
  set a private vb2_buffer field. A partial sync belongs in videobuf2
  and will be proposed separately (Sashiko review of v2).
- Patch 5: add Fixes tag (Sashiko review of v2).
- Patch 4 (was 3) unchanged.
- Link to v2: https://patch.msgid.link/20261219-tegra-vde-fixes-v2-0-e76a84b80847@proton.me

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

To: Marek Szyprowski <m.szyprowski@samsung.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
To: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Hans Verkuil <hverkuil@kernel.org>
To: Dmitry Osipenko <digetx@gmail.com>
To: Thierry Reding <thierry.reding@kernel.org>
To: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: linux-media@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-tegra@vger.kernel.org

---
Jerome Berclaz (5):
      media: videobuf2-dma-sg: do not skip the first sync of a new buffer
      media: videobuf2-dma-contig: do not skip the first sync of a new buffer
      media: tegra-vde: size the bitstream buffer from the frame size
      media: tegra-vde: allow cache hints on the capture queue
      media: tegra-vde: reject CABAC in the H.264 PPS control

 .../media/common/videobuf2/videobuf2-dma-contig.c  | 11 +++-
 drivers/media/common/videobuf2/videobuf2-dma-sg.c  | 11 +++-
 drivers/media/platform/nvidia/tegra-vde/v4l2.c     | 58 ++++++++++++++++++++--
 3 files changed, 75 insertions(+), 5 deletions(-)
---
base-commit: b7ac871daee981f1963f632586ff9b9d898ce5dd
change-id: 20261126-tegra-vde-fixes-ffe9cf098bf8

Best regards,
--  
Jerome Berclaz <jerome.berclaz@proton.me>


