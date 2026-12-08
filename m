Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756842;
	b=1Z0c5PB6N8YsagxeyiMM8anUUrmZXWIA/Y99cdWILmUCRaFBvICIJ7oYQpgw28D2OS8e
	 ZtsYZZMK9bWWPEJedNTwqn+LVLUaTAMIDat2MSoc64VpnjhnnlYbHEn3xmtJgJVrTjvHk
	 gGZ0UhP6QCdx2VrXyNJcpy8ARYLpaYAI8XkuPifZYNKxH2si9Uc5vrjSK7kdsmEl3f+NM
	 BB98BrG5FJ5BkOJPnnCwQllHTqzlVI3vGUXd0tfAcgwmIaiVUAMXLshv/jCxQ2206J0gJ
	 oeaB1wUV6tl5PPSUoDuKSTFoyMuwrafzTG5H8jtF892NF6YOWCJRSh0GK9ybzTBMRTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jVaXq/t4U0fDpm0S7NB+zBoB6gWffMaMGIfge2L13oo=;
	b=wltnJmByeOkbzwiJZkZKc8SgzguC7bQxcu95phJZu3jizLQWDgJMJ1SmFsojIAP9ZTOj
	 SI1LvVYD25vif7CyMr28O3dJ4B7HVfpJ5yPPFveK7lm8e/nrk97qy+T7GaJkzH2wndcDC
	 OoEocb8lCUhsugUnrqdc+aEfJqNUfiqOTtuuL6lczcXY28oYssKxVc+XXrZpvdX8Tw6L0
	 KsirN7UIs/wuPP1ENf6SfaJI6NomwzkaXYmhMOFZtV/I2lglGNznPO9MMCueNR3WCnsHf
	 yHw2F6TaInraRD6HqKum2kffAQMCYAosAoU1XvVM3QbGDjfgxOPWYnrL5OfNFk0jVdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzWa9Jlr;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83065606A6B1
	for <linux-tegra@vger.kernel.org>; Tue,  8 Dec 2026 19:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83065606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzWa9Jlr
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5235be7be9so6761166b.2
        for <linux-tegra@vger.kernel.org>; Tue, 08 Dec 2026 11:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756841; x=1797361641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jVaXq/t4U0fDpm0S7NB+zBoB6gWffMaMGIfge2L13oo=;
        b=AzWa9Jlr9z1vAZhyzseZVJGa2vF0vZ7/xLpgoifqxUIyKXlHZ5q13/fwn7FjbkDsVO
         dAcZwTAB8NTxZ47jVQZfUpjSzmXXcFsrCMswA1ivg2tKYmwBkueJC2981mVfopX0qyaT
         vjfU7PoL1ycnrR5yxLPkdzEKEsQoBvKTjlnpMZJpxDuBd96eaySjrJNY2S37TnaV+anc
         2zFx+OstgssnCaZ/4ZzLv9zPcJgesuUgqvWJUjGmuREQEA28qLkdp0fvYbOaauWPt535
         W7Oy+gpaWnjvd/T2/D8weVXx1mJt+31G6d3/iZks5ruwHX/FG7vN5MMSyTB6MLPZlnjc
         ZNqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756841; x=1797361641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jVaXq/t4U0fDpm0S7NB+zBoB6gWffMaMGIfge2L13oo=;
        b=nScNABciAXdFe2zrI2HU+nTmZetjLRhQcvD1FARcaDXT6l/iBUUDg640uoP22DrIWX
         +WNe3aykTGej3sNaQiLKCN/t9hFGpJsDKzaBtalv2/ebi9/zTEKltuhgjpIFiruIbcHe
         ZI/OPCWK0EhT3xDcCqRd2qXkcu91FPOMlToyfutjGf6wFjBTFNicIFgLQPBMeRxuIcZ7
         4n4Mrrx/ux7ip1uXfN8dCowotmjLQDeMs0JQ5vLjW+WFFsbnFtxmvDyDNELPBKvFi4sI
         Bo25xMjy2WlBHmtAnQwfHL+dyi4/MBnaOKlvw+Ef07zjbY1nEIjF8yyhHQ6E/1RGpYF1
         C2Lw==
X-Forwarded-Encrypted: i=1; AL+hErGe5YXws2qS8062nWyfxi74wpyTmdtXyCAqwURg9buWGtQrjDVBrDXl80zujSjk59FyrL3o49xiIiyp7Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+LaKkWOeybv5zouEWIiLGi3ca5peSaGclxEVaw05sQfSi1/zsO
	l76w4wLHA3W7W8EionnhIQIkAQHbucs68asB+nboK8J5i680C26us7tW
X-Gm-Gg: AZFdTZfXydjUsBU/R+Wss8yG7ikbEbGGJCj29bUsU+pC7j02m/u7FRwW/yx5xyl0JQx
	I0yaZYwuDGY2nVumP8jwnSTdsihto8w+4q8e5BjhvQmqgSSaw8x+XFi2RwOMKRFKe2EM4Wr6Eff
	EkIN3WC3twta9dIWsxlZNeIU27q9sWNxaFW8a9BD1/w3lHCT4wsO8QNOltZsN3m9PSXMJhHtIKN
	bpnV1TdFScWV16GZ8Li8muiJy68o0LPRXV2IDlwSu+AAjXmzTYzqcjavzgc+Jj6+naVjlwq6BvF
	MQKLOK4xVDxpdhtQiwssnp3cuWU3aQFb7e9ugatN9yiR9nfFwooG5btMXjsvsLeazQr7T/dScZc
	uD9ME5q2V52Mth4UnFa/tCXD4dOHnWhb6J+zpsG/hrsstK0ovj4IYkitjAcBapbtWNFS1UUPHU5
	5q4dP6OVDK+Gb/MjKUI5JK4ZkHnXAQWnT2exnTJrgxN2nSMO0WYMzcH2Mc2RbyzzIPKREduAwjn
	ZyuiE/W+KozeUNNh4x9eHHG9VPuu/4OthNiAtCS37Isz4Ko3hlP5BQfIFj9/t4Oelu344XdLe22
	+ixtuTGiD3cEuvzVQVoyT3hMMzvgdSr/FDsOjoQh8gshvOyN12O/9+AR8JacwpyM7bH/jrkTD+m
	NMdzMd5UhsA==
X-Received: by 2002:a17:907:6092:b0:c52:5bab:7470 with SMTP id a640c23a62f3a-c5596438669mr35098966b.30.1796756840938;
        Tue, 08 Dec 2026 11:07:20 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:20 -0800 (PST)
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
Subject: [PATCH v3 09/16] media: tegra-video: vi: Report stepwise frame sizes instead of querying subdev
Date: Tue,  8 Dec 2026 21:06:38 +0200
Message-ID: <20261208190645.69219-10-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208190645.69219-1-clamor95@gmail.com>
References: <20261208190645.69219-1-clamor95@gmail.com>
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

Update tegra_channel_enum_framesizes() to return frame sizes supported by
VI instead of forwarding enum_frame_size to the remote source subdevice.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 22 +++++--------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index b8fd5e3633c41..cc5904a577caa 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -319,29 +319,19 @@ static int tegra_channel_querycap(struct file *file, void *fh,
 static int tegra_channel_enum_framesizes(struct file *file, void *fh,
 					 struct v4l2_frmsizeenum *sizes)
 {
-	int ret;
 	struct tegra_vi_channel *chan = video_drvdata(file);
-	struct v4l2_subdev *subdev;
 	const struct tegra_video_format *fmtinfo;
-	struct v4l2_subdev_frame_size_enum fse = {
-		.index = sizes->index,
-		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
-	};
+	struct tegra_vi *vi = chan->vi;
+
+	if (sizes->index != 0)
+		return -EINVAL;
 
 	fmtinfo = tegra_get_format_by_fourcc(chan, sizes->pixel_format);
 	if (!fmtinfo)
 		return -EINVAL;
 
-	fse.code = fmtinfo->code;
-
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	ret = v4l2_subdev_call(subdev, pad, enum_frame_size, NULL, &fse);
-	if (ret)
-		return ret;
-
-	sizes->type = V4L2_FRMSIZE_TYPE_DISCRETE;
-	sizes->discrete.width = fse.max_width;
-	sizes->discrete.height = fse.max_height;
+	sizes->type = V4L2_FRMSIZE_TYPE_STEPWISE;
+	memcpy(&sizes->stepwise, vi->soc->framesize, sizeof(sizes->stepwise));
 
 	return 0;
 }
-- 
2.53.0

