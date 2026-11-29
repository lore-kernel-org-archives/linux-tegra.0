Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975680;
	b=kZJmhD6YN6taqQ1rwB1bikAgBoQBf6jqInr/hxkVivo0PX60+dYHuFMmyf8+Qk36PwR3
	 Rko1JojO994YhbXCNfyy91E9v/MkdyuTKdspk7amN0pbX+eOdbzoo1NjwtW+/gc0cA+r2
	 flEN1/9xtgtVNwUzH5BlcNjkdZM0HJbioeYRIzHuEGrv7qz38b+V89MEgFc5oHYxqKdDa
	 AkbbxXOVfgG2165379mEU28ihZqxLnkQw9PtYKeSYcwYs5U3rSGzDilB1lwgEcMjNV3PI
	 X5FD4al8Pa0KXF2xXzVWPzE4g9Zg2yfIOJCmfO+Unb+iq/A6V+BHff1QLj3BJNSlTdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+rUQlrJM6V1zh1SgadBAYvYIUz0WD+g8jepXHHq1/VM=;
	b=f+JvULl2TIoT1xxrIdeiaVK20Q2Xsk+jevFIiEu/CimJDnxB7zA9r1iVppIQ+FFHTJ82
	 UVVKI9vU7Hsl7RUBuYFHQimPixjIC+6VqtFyVjdgOSxwepexW11j4lV29AU+JI1Jm7wTe
	 7VCDkpXSO5b8f0XRS8dHNnlfZ20LouS3MCZOjbNXIqTCab7DTlGT8zISQ9hOqo/e35M9P
	 bE220EkGALvgBUObNNfcP3+zeuStLOUBSXF8NrgQrgJCDXOQ2SxW65WyKHdu1myFuE5vy
	 6ySFHGRLvLyU+UbieeXORs6orv8xN3TGIqdwTl0CM5WKCApNDOc2MpQSy0w+bU0CM4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zCxABgbW;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8300E606A6BC
	for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 18:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8300E606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zCxABgbW
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c50e26763a4so645416166b.1
        for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 10:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975679; x=1796580479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+rUQlrJM6V1zh1SgadBAYvYIUz0WD+g8jepXHHq1/VM=;
        b=zCxABgbWf3DAb9t94YXyadnpG4O5hpacZIN1Py5k2hUesGMiZ4uLIxhYYimex/8Dvp
         cYbclwWbfCUqi+QFbJfUnW/d2l+4IM/0hQNQS2+mwVNE6sIj1MXjF8WwJmQEigciUtsm
         TZ/Po9SCiGbqOrVxl2kHm1YCOCy/JzbwJGiUKnicKY3ljJSVoLgeReFzmMPlU0VMhagL
         +XY4xfUvAzUhps9iG8tX0O1F6HR6zPJK2BYxZYb8WVzaM9xaR41sAHFnLMlP1WfyWZpa
         QOSoogPlDDtULknNV/z97gDOaXPYCzg5ukuRzeCNi+qq/CowLNq/ctsFbdv9Iongy809
         bTjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975679; x=1796580479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+rUQlrJM6V1zh1SgadBAYvYIUz0WD+g8jepXHHq1/VM=;
        b=yTQyYn64eN9Ivokzp7/v0B8LMcf5wBv5sq+a4FPchYnXY/p56JrSLgCOYpUteKbRFI
         kGBL2GRV/1q96g28H8eOwi975PFBUjZGEFjrEouSO2Ud8vLQ9/GdGdND9APzHleDJ2Fe
         NTRmW1u80M0ew90OwAqirR4jVfHmcgQujLgn0IBzafgWebSRFV+R7PQ27bP4YX0ZGnSE
         LZcVCK5dR5DQbVYZmNls/CR3ZyB8gjR4zAq20XyGZTA7JTf+L3kg2Re6/Rpvy3yGmkeq
         TQGy4GfSU8pXIkUBpwB2j9wH1TEuo5Puzbxp0ALFL1KbLcG8o1B5Bcz/eo61eMXpiBSr
         KCbA==
X-Forwarded-Encrypted: i=1; AL+hErEHpHecDt0yGDG1zlysGWJZXx4gyRpqTR1kUqDbV3FKFAhYv3lsT7gnlGD3nDkPi/Jz9Wux4AVjbCJM7w==@vger.kernel.org
X-Gm-Message-State: APuU4Z8KfgF5zlXESnN6ZBoc7rNJ8koD1yvr87GpF+aoYlVLsMujNEfa
	o8AgA95ymwnucEJdBHlbeuhVLTS0UCa13ExNRe+i4Woylf9S5/5KuySE
X-Gm-Gg: AZFdTZcZ1TWufxK4lkZPhb+cqJPy7WyT/GxNaRlvI4NJH3+maTGX0q/y3ve4/oOWLuI
	9NJ+3B8B7/zCy5xLjoJZYRqxb7iSXzh+54V6Pct5B1vr1i3eambLlDJu26caeebZNK3Xi2O65j4
	3Z2g/ylHxnFssfboNRfUVXkU2cmDRQw+je7H53DLcpA8pZjcI5LcPO0IiFuY5A17OdI0O1/cU2N
	xN8phg+pILg478fK4JtYk1h1r8lRSGqbT8LxWXWoc6e8B4IBh8Ja4KZzq+UKZYim/Y3PzizcMTV
	WQXWXLYwC/KjUVhA7Esf6z8Npt5xBo8YaAcVEfoP2AYaRB9XhEW2v3O/84O9PQqy+3vXLHoHrt5
	eBl7+sWDRdomx4Nmj6B7MSjEoJ5WsleSY6m97FQSbvg/d+iZVAxTYtDhIGtg/Ws4x9uE5VuXa0u
	/ThKtyf9YslPX4ErS5A6OoQMwXUwY/gh/yGzzrVuoL/kDWxlK0N86BoJnt2NqufeOXpe+NG/Kko
	zdHYCZHgaoclQaDlTzF4QUTSCECK9gr7t9mDoSW9ZJSrU7SAhrB2g+0QqPjQcAE4ShmasoqhfNP
	5xWg0bI0jY+Rk/KCTHHRVS3u65b9GflOPMlNRB41/EnkFEMlaw0DqUIBg78R9AfQN/MDAf+jxI/
	+B5XGKNbGwg==
X-Received: by 2002:a17:907:6091:b0:c3e:f39b:2286 with SMTP id a640c23a62f3a-c513a25e36bmr2530463966b.0.1795975678872;
        Sun, 29 Nov 2026 10:07:58 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:57 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH v2 11/15] media: tegra-video: video: Resolve video device via media graph on notifications
Date: Sun, 29 Nov 2026 20:07:18 +0200
Message-ID: <20261129180722.142186-12-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129180722.142186-1-clamor95@gmail.com>
References: <20261129180722.142186-1-clamor95@gmail.com>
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

Walk downstream from the notifying subdevice along source pad links via
find_pipeline_video_device() to locate the associated video_device and
channel instead of relying on v4l2_get_subdev_hostdata(sd), and filter
notifications to V4L2_EVENT_SOURCE_CHANGE before forwarding events and
marking streaming vb2 queues in error.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/video.c | 74 +++++++++++++++----
 1 file changed, 59 insertions(+), 15 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/video.c b/drivers/media/platform/nvidia/tegra-video/video.c
index 2e84385708bac..9b8f57415778f 100644
--- a/drivers/media/platform/nvidia/tegra-video/video.c
+++ b/drivers/media/platform/nvidia/tegra-video/video.c
@@ -7,38 +7,82 @@
 #include <linux/module.h>
 #include <linux/platform_device.h>
 
+#include <media/media-entity.h>
+#include <media/v4l2-dev.h>
 #include <media/v4l2-event.h>
+#include <media/v4l2-subdev.h>
 
 #include "video.h"
 
-static void tegra_v4l2_dev_release(struct v4l2_device *v4l2_dev)
+/* Walk from the caller to the video device via active links */
+static struct video_device *find_pipeline_video_device(struct v4l2_subdev *sd)
 {
-	struct tegra_video_device *vid;
+	struct media_entity *entity = &sd->entity;
+	struct video_device *vdev = NULL;
 
-	vid = container_of(v4l2_dev, struct tegra_video_device, v4l2_dev);
+	while (entity) {
+		struct media_pad *src_pad = NULL;
+		struct media_pad *remote_pad;
+		unsigned int i;
 
-	/* cleanup channels here as all video device nodes are released */
-	tegra_channels_cleanup(vid->vi);
+		if (is_media_entity_v4l2_video_device(entity)) {
+			vdev = media_entity_to_video_device(entity);
+			break;
+		}
 
-	v4l2_device_unregister(v4l2_dev);
-	media_device_unregister(&vid->media_dev);
-	media_device_cleanup(&vid->media_dev);
-	kfree(vid);
+		for (i = 0; i < entity->num_pads; i++) {
+			if (entity->pads[i].flags & MEDIA_PAD_FL_SOURCE) {
+				src_pad = &entity->pads[i];
+				break;
+			}
+		}
+
+		if (!src_pad)
+			break;
+
+		remote_pad = media_pad_remote_pad_first(src_pad);
+		if (!remote_pad)
+			break;
+
+		entity = remote_pad->entity;
+	}
+
+	return vdev;
 }
 
 static void tegra_v4l2_dev_notify(struct v4l2_subdev *sd,
 				  unsigned int notification, void *arg)
 {
-	struct tegra_vi_channel *chan;
 	const struct v4l2_event *ev = arg;
+	struct video_device *video;
 
-	if (notification != V4L2_DEVICE_NOTIFY_EVENT)
+	if (notification != V4L2_DEVICE_NOTIFY_EVENT ||
+	    ev->type != V4L2_EVENT_SOURCE_CHANGE)
 		return;
 
-	chan = v4l2_get_subdev_hostdata(sd);
-	v4l2_event_queue(&chan->video, arg);
-	if (ev->type == V4L2_EVENT_SOURCE_CHANGE && vb2_is_streaming(&chan->queue))
-		vb2_queue_error(&chan->queue);
+	video = find_pipeline_video_device(sd);
+	if (video) {
+		struct tegra_vi_channel *chan = video_get_drvdata(video);
+
+		v4l2_event_queue(video, ev);
+		if (vb2_is_streaming(&chan->queue))
+			vb2_queue_error(&chan->queue);
+	}
+}
+
+static void tegra_v4l2_dev_release(struct v4l2_device *v4l2_dev)
+{
+	struct tegra_video_device *vid;
+
+	vid = container_of(v4l2_dev, struct tegra_video_device, v4l2_dev);
+
+	/* cleanup channels here as all video device nodes are released */
+	tegra_channels_cleanup(vid->vi);
+
+	v4l2_device_unregister(v4l2_dev);
+	media_device_unregister(&vid->media_dev);
+	media_device_cleanup(&vid->media_dev);
+	kfree(vid);
 }
 
 static int host1x_video_probe(struct host1x_device *dev)
-- 
2.53.0

