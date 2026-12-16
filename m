Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413515;
	b=efH95QOh/3WF5pnvFXO6zG2XMSUQJpijJkVzWhqfkQEVuSjDcdba0m0IWmQ10PNaYhvu
	 tCHprvqKnXBkIFCSjQQ8HSJKGJVUOg3h4239+XRdNY/M2hd4nbBQpRHUPKOi01AvlOBr5
	 cgMwDBvsWsv+V22IWNEMo4jqkV2qnbQLaVkbfhF3tF4KxCRNYmQ5LofnKp520SbS0O1ta
	 qMkDEYYWiCOQ+OPIx1B250Zo3Sm3EXJSCJw8jfkzS52n66Ym5sZVXJlwkyK/QqwSsPRAj
	 o595yIaaFxIAr0c/lSr7Shdchz/gTrH8oixPu6eekrxeUKu4mg5w+r2HM6AW7XbDRWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tIdhQeaUPgust8ePVLF/8Fn3hJDpBcDBBFBcgrJYWPQ=;
	b=cakAhwhzJuCqTpiS2DZ/spS6R7BnoagvgKPEQONmj0ReFjOIyVZUEGQE1aG+dxkW00iD
	 OZo3V6/nCpV34czS9s/WhO9Hprvx8XMkQb+o40bNaeZdeA2BT/zNlpedi5sVj1rx085E3
	 2wN4O2OJyuEHRT1rn1rurmtbNG+L8sxCM8VgcdmxMPUvoRwwkS3aeocqicYoXDCtPqLAA
	 snKsfp9AWTAXithXeXJkC1ClyTJIUGYbR6eNj0yGgvUrUrVKWHQlBYdEsWA7IBbZ/9w8W
	 EBU1gH4ulHDVLkvCRO+bNFEY2kuQ9WNFe3YAsZREqnEgRmGhPcO0QWvARJwfjS4wP0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSlGivmn;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 005DC606A327
	for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 09:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 005DC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSlGivmn
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c525b413cceso311295466b.1
        for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 01:31:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413513; x=1798018313; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tIdhQeaUPgust8ePVLF/8Fn3hJDpBcDBBFBcgrJYWPQ=;
        b=pSlGivmn29YMmU9nIvF7GKwXWv1kH3wGeeQe5kwekRKljywdY5T/I0GdyEm98LdZoV
         V30DoNmhJDe5Aopum34Gz0624Zd7+TcwyOduoYm0yoNkOjm/XFKnDOvzibTH+1Zf7Cpt
         grCwQdujTU+3aUF5lHlmZb7GfwrSrCKTo9WmfO+wsgQ2720XJY/7Mj4knXK788e7dxAA
         Bnq1S8V5aAr7HT37D5FrFqfPvtRZdZj/V/h0O+fQ7w2t56RyjKTcu0S5Xnker/vxwT0I
         oF7LYh4l8TBYzsRD9N97Gi1DSYVxCclvWI+9Y7pz+j6HUzCGMhHuadd+zWEBzOR4foAg
         EZRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413513; x=1798018313;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tIdhQeaUPgust8ePVLF/8Fn3hJDpBcDBBFBcgrJYWPQ=;
        b=orfOBUin4g5W1LcwkZPYgoml2Mro9hnhPVUeeQNwLBFr75bqWyC6s72TUFuEtHDprc
         ZgHDa2jPkUI7pj9uGNQjj7Ni+fA/l7RUJzj6Qgskd0/1d7sYyWr+ekOwg1zYPQpcjiEg
         C9QnYQffHsmwovHoxzXuTmjh8cgzurg0xdsy4VNDkl1w489yj0etCE5RS5LCkfbmCLs5
         mD00wldL92fuGYXNjBXLR0yNkgbQp3duoEiR0EynhWXFEzP8b6n7e6gek2KgmHYN2P/U
         CaV2kFJ5/RgXXAOWeJmFXXgdF6lfw9ETg4poJslEdlaex/VSqwDo5t8rvAw6d/+22ePq
         xZxw==
X-Forwarded-Encrypted: i=1; AL+hErHU+vgYPUZ7ToFkhyMHYi0shcbSKzcfYLrNeGoNM//BE7as7KLcglAR+XcXQz4zJxHG4+d9s0xn8MKmdw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHlsDPXDvqEKSg04FefbqnhVayDAqlWhis+/CjBLpBLELnhItQE
	pWVR37AaBDP6C6c5t+JRiTxiIcYr6m3TAhyLuZ4I3p4QOwWeC/A1sfEr
X-Gm-Gg: AZFdTZfpURrYI4LOujVXbnok6Mo5jOaSVOJbi33FMRFikm7kTZn8Myrr4bojkEZfiE1
	oJ+bO1lwJ+sgukE/WDnz7HS2QHsVHfsbFERTHxkIRnvjWjvmyu6sqghCPVWZzBi4lrFBFwOmOkR
	yBZdBWlydWKJBrTtpf8brkgRfnmTY0817ieiMOht/8Q4b0JmZXg+6kVw3hlsqi4w/SIjABCslwM
	nP7+qrV9b/+3ryiwFYVwjTBlHuD9Uk6jxMvW4cVf0JpKWLr1RoW8zodIKFzH3YectL1D55LaGSC
	dpUc8Xz1vj6JU1wEb01JZ+CVttxTxuBGvD4Ht/vf4jo4sKkaI+lnpCKY+R385t8rDcZjfRJM2Sk
	ScrPlOxksVQqlr/pRjn/f+1ptvTtZm8E6BclzcJXsXE+RVL30tUNpm1CKMq5Z4e83F7p92zm1Tf
	jGqt+hGJdkOlE9U4B4cxtqexkvMAmSfRgMpl6Ryz1/rfivK8qfwS5WoAQh0VvdusiFaGncqjlvN
	HOzk9b5zE/JVhwupyBy4y+qv7ZFaFvZJ+IH8qMbWJcxX8NL6R5DWPetKwpHJ3KXUYY78LKTwaAa
	n2/YZkW+0nDgUwUcxF7DmkHS5mRPDEu13mc5HXbvkVH3FlW3W0UVN9Fw7s8FmeDm5vbr+KrVJNQ
	qR8+SUfnjE8iVn1awFICnMKhn+GEfJ6M=
X-Received: by 2002:a17:907:fdc1:b0:c55:f3a0:42f6 with SMTP id a640c23a62f3a-c566e4656a0mr187677466b.18.1797413513027;
        Wed, 16 Dec 2026 01:31:53 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm63761366b.12.2026.12.16.01.31.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:31:52 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Hao-Qun Huang <alvinhuang0603@gmail.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-tegra@vger.kernel.org
Subject: [PATCH v2 0/3] staging: media: tegra-video: vi: fixes before moving to /media
Date: Wed, 16 Dec 2026 11:31:30 +0200
Message-ID: <20261216093133.148097-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Sashiko reported possible preexisting issues in my patchset that
converts Tegra Video from video-centric to media-centric. This
patchset fixes them before migration to media subsystem.

---
Changes in v2:
- added Fixes: tags
- added vb2_is_streaming() check into tegra_channel_queue_setup()
- added commit, fixing tegra_channel_setup_ctrl_handler() calls
- removed video_register_device() comment
---

Svyatoslav Ryhel (3):
  staging: media: tegra-video: vi: Run channel_queue_setup() when
    *nplanes is non-zero
  staging: media: tegra-video: vi: Setup controls before registering
    video device
  staging: media: tegra-video: vi: Reject HFLIP/VFLIP changes while
    queue is busy

 drivers/staging/media/tegra-video/vi.c | 49 +++++++++++++-------------
 1 file changed, 25 insertions(+), 24 deletions(-)

-- 
2.53.0

