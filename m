Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413517;
	b=fZ+Wpqyi6Sexd+K4cYeNryLF4C9zjVP9PwUT6gJr4xYkOPe7H2WvR1GL5plOd7Xqr5Sd
	 o+2UzVfBbm0qCyH7qxhYYhEyKEda0lzpIfELnk2K+CgwHMUIzKOG/1Ycm+eyTUayKztTg
	 DecgEITKWTkJU2OaUQy5J73p+qoS/7NmTjEZqPBri0pnKYB41h8jLqD3CeOI3/qKQGWgr
	 GWwOAXo7M4XngQ1KU04a/oNcdD3pf/q7U2Qx6dYIQp3qbJBZz9XIi8faVMjS+kBBt+3ct
	 pmm4S8EeE1tWUqxXv00wlS5ImrZynq/yAtSnU6+7EW7Dn+1z7LWIXkqYITi2Oyjej6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LcNr3XTcEhRCVgcKp7ICmskC4mQW9/eqfdWzGzvT5B0=;
	b=kP0c1lv4+faO7LBVPo9syuWK0MfR8Ens4GcnqyYd/Ma4gswLfAe1oE7JuNgsRv2V8O7g
	 2FNywm4atZPU+wbkFsHPI5nicvgP060biXvLNAHgyP/bcwXZplfo9BbBWuR1qPOQJuLU6
	 n8xTIGlpppYmNfhhtznjM9xNQU9p+RkyhdGDD5Ip7hD0UR5HFHlzDMbFP8jVTOQhzUarI
	 InMuCHDtwCJJvCBMAilrec18CQeXu0U2UctEUqMv9ETirjNR/MyK/EZPMeVTT6/BSzh1B
	 Q0LgYOW5wERXf5aWfP/FsaOAYQQXX/U7HeGAJ8H7WR06GU2aAJunPtzYrxXyUlIViig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9nENHZi;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AAC9606A32E
	for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 09:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AAC9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9nENHZi
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55e785b41fso274837766b.2
        for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 01:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413516; x=1798018316; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LcNr3XTcEhRCVgcKp7ICmskC4mQW9/eqfdWzGzvT5B0=;
        b=W9nENHZi2nRizzUCQo470W9/IBnxS+VjspX5DORu1pCBMBE4PMv46b8ZTjSe3UMcX2
         0/UQzPG59GmNN3RR5828nyprrTX+L/5EXcm3DeDXOSRwe2EHHXnJsIid3bfBnbfVA7jN
         jGWZNpe3iSCBDT2yzLUOue9bezZME88aesPGHeJ24h21hp8WPpFywnUEoO3jNicIJj1N
         cgCUgWt10htzsb3jpKfBj4kA1GMKbq2xsFtP0Zyfa6RmIUofWck5Lk5ONAtncXlZRvzR
         59B2zJdilJxQYzeEyBhpE6CkSK7A22YYRfPpXIgzs1IlRSnekhzsNjSH/iIWp4att5Cp
         35vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413516; x=1798018316;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LcNr3XTcEhRCVgcKp7ICmskC4mQW9/eqfdWzGzvT5B0=;
        b=lcQb3DchZPwP68TSMXuoLKFkk7QlljxOXTLB4kaPQYyKgDDrrTVs88cLG3VLRv/xcm
         4AM9RXTbL579BAqY/8x0A8WqRWxaOrxspolKVjJqidbb8sgtXtY8JCqo/vSwdVJiHiWx
         KlSKs/cUDHc+GnkGl5miVHlSkNnmOG8mpSjC1I2itG8onyCOUgNxFmHNWNrnaehnA1Fs
         jSN6jubcz+3QCX8W0RcGHNdOzwLcj51z051D8nZUkA/FMjh3m4aX+c02mYU7DYh525Sa
         jlWtz8LBJycnUeIgJ9mfNip7wbeUD/kXVtusrL/S3rl3yCkoUKaIiO3Dr4UICXqk7T8H
         moqw==
X-Forwarded-Encrypted: i=1; AL+hErEmhfK9IxGydxm9VCleN7QIp0Krt+m+ElIJKL3Yn3sq6Ost5lqxk+tK+42MK6d8n/Ay7OPHgNrSSn5XJg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEZPlOMJa4aohKqifylNZIWPLp3enMOIsViAt0W6acO5/8w8M1x
	w2LufbSWS1pv5Qc8oZzhbMVCnt4ezOt/l3j48jblRpqrZyYqnp7MkTbf
X-Gm-Gg: AZFdTZdNE22qezUq78BAxehOksMBYlZU2pP+YmrtrRLAmJ1W3RQJeYOrzllCsFUZ0Gj
	OeC5Yn2fx9Gavn9ainBl8Yt5RYxv32v1dFllsP+bnqYmiJchcYiiDL6lTRnYeEmtNlsfhGhIeVU
	m9vk6y/PjOJXZJs+6R6Yu4NYBBqCPfngmDRmNq5GTRHcXNa3kVFAiq36dXSQllRaK1b+n2HxZLK
	Rr0R7Dv/OLqEXv/a1fszx/bdxqIb/xS2YgWSPCE2fYwYsVDPP14i8EGTzvjPdvEbglnfXVD/36e
	Rd5YdS4fD7VmhHBdpqoho1eOWnuY8pXrVNOWkYGDARaFkENzpU5slGoed68GSR7ezDlSUFk+exH
	3cOco+i5LE3JPbwL19eZjBe/3+H3aEl/Dyw3xPI6befGn4vi6sFCPzZ6FGfwurIAsTc/UcNM59X
	DAXcgAECQ/YmNB1CqdYpt+IDAd4CyxCjY/fEMpXi9EWT2VCIKq0EcmZUxyg5F6RsBEReaIkXB31
	wXf/Tj//uA2i4RKVsLgI9uGOFS4oJjrn/Rt3MqmyNKRFKkwQ2n/skLge9Dj7/NtgsKfu60iOO/j
	vCYeS7vNi8E33SQlvbM7mdZnX3dNf7wt7jBrGPrX7uRiwuVgpHeq82a3dip2Rp5cVN4HN7UGP26
	ZoO0z5NrsjaLQLbBaHrx6Q4xRGuqUn0o=
X-Received: by 2002:a17:907:a30c:b0:c48:9228:bdcb with SMTP id a640c23a62f3a-c566e24b5a8mr180382266b.3.1797413515615;
        Wed, 16 Dec 2026 01:31:55 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm63761366b.12.2026.12.16.01.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:31:55 -0800 (PST)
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
Subject: [PATCH v2 2/3] staging: media: tegra-video: vi: Setup controls before registering video device
Date: Wed, 16 Dec 2026 11:31:32 +0200
Message-ID: <20261216093133.148097-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216093133.148097-1-clamor95@gmail.com>
References: <20261216093133.148097-1-clamor95@gmail.com>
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

tegra_vi_graph_notify_complete() registers the video device before calling
tegra_channel_setup_ctrl_handler(), without holding chan->video_lock.
Once /dev/videoX is exposed, userspace can open it and run VIDIOC_REQBUFS
under chan->video_lock while v4l2_ctrl_handler_setup() invokes vi_s_ctrl()
holding only chan->ctrl_handler._lock:

  CPU0                                CPU1
  tegra_vi_graph_notify_complete()
    video_register_device(...)
                                    VIDIOC_REQBUFS
                                      mutex_lock(&chan->video_lock)
                                      vb2_core_reqbufs()
                                        q->is_busy = 1;
                                      mutex_unlock(&chan->video_lock)
    tegra_channel_setup_ctrl_handler()
      v4l2_ctrl_handler_setup()
        mutex_lock(&hdl->_lock)
        vi_s_ctrl()
          vb2_is_busy(&chan->queue)  <-- unlocked read, returns -EBUSY
    goto unregister_video;

This creates a data race on chan->queue.is_busy (and chan->hflip /
chan->vflip) and makes v4l2_ctrl_handler_setup() return -EBUSY even for
the initial default values. tegra_vi_graph_notify_complete() then jumps
to unregister_video, tearing down the video device and failing channel
initialization.

Set up channel controls before video_register_device() in both
tegra_vi_graph_notify_complete() and tegra_v4l2_nodes_setup_tpg(), and
return directly on control setup failure before the video device is
registered.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/staging/media/tegra-video/vi.c | 33 +++++++++-----------------
 1 file changed, 11 insertions(+), 22 deletions(-)

diff --git a/drivers/staging/media/tegra-video/vi.c b/drivers/staging/media/tegra-video/vi.c
index 7bf17ed5a91a1..d6dd6830e493f 100644
--- a/drivers/staging/media/tegra-video/vi.c
+++ b/drivers/staging/media/tegra-video/vi.c
@@ -1388,6 +1388,10 @@ int tegra_v4l2_nodes_setup_tpg(struct tegra_video_device *vid)
 			goto cleanup;
 		}
 
+		ret = tegra_channel_setup_ctrl_handler(vi_chan);
+		if (ret < 0)
+			goto cleanup;
+
 		ret = video_register_device(&vi_chan->video,
 					    VFL_TYPE_VIDEO, -1);
 		if (ret < 0) {
@@ -1411,10 +1415,6 @@ int tegra_v4l2_nodes_setup_tpg(struct tegra_video_device *vid)
 			goto cleanup;
 		}
 
-		ret = tegra_channel_setup_ctrl_handler(vi_chan);
-		if (ret < 0)
-			goto cleanup;
-
 		v4l2_set_subdev_hostdata(&csi_chan->subdev, vi_chan);
 		vi_tpg_fmts_bitmap_init(vi_chan);
 		csi_chan = list_next_entry(csi_chan, list);
@@ -1585,17 +1585,13 @@ static int tegra_vi_graph_notify_complete(struct v4l2_async_notifier *notifier)
 
 	dev_dbg(vi->dev, "notify complete, all subdevs registered\n");
 
-	/*
-	 * Video device node should be created at the end of all the device
-	 * related initialization/setup.
-	 * Current video_register_device() does both initialize and register
-	 * video device in same API.
-	 *
-	 * TODO: Update v4l2-dev driver to split initialize and register into
-	 * separate APIs and then update Tegra video driver to do video device
-	 * initialize followed by all video device related setup and then
-	 * register the video device.
-	 */
+	ret = tegra_channel_setup_ctrl_handler(chan);
+	if (ret < 0) {
+		dev_err(vi->dev,
+			"failed to setup channel controls: %d\n", ret);
+		goto unregister_video;
+	}
+
 	ret = video_register_device(&chan->video, VFL_TYPE_VIDEO, -1);
 	if (ret < 0) {
 		dev_err(vi->dev,
@@ -1611,13 +1607,6 @@ static int tegra_vi_graph_notify_complete(struct v4l2_async_notifier *notifier)
 			goto unregister_video;
 	}
 
-	ret = tegra_channel_setup_ctrl_handler(chan);
-	if (ret < 0) {
-		dev_err(vi->dev,
-			"failed to setup channel controls: %d\n", ret);
-		goto unregister_video;
-	}
-
 	ret = vi_fmts_bitmap_init(chan);
 	if (ret < 0) {
 		dev_err(vi->dev,
-- 
2.53.0

