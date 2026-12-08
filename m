Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756839;
	b=bg+mO81048O2Kd45GX/ZU3BbI3mxtXzT6NqDd2k5aV6auZEOQElkg9V4mQJdBT6bgY9t
	 Tgt50t4ao+491/AMjRO7fsIZiGo8jF937DV8VIcfQv29UPYViN2VBa872yhcsgn7svsub
	 e3gDH7AUHQocXieCf0g8ofTeLbLZPmcE1G+LILup72U7+kKhXBEPB52BBAMPlDkYAMBU1
	 3OEC7SOw+EjkVzpTYfnhHze4DG1mg6YEm6BvCRT2pd5xLyzOxQrf/TFrYJzwSD62h+yTC
	 KEZsKpDS5LHNP79HcaAbdQ/ZmuvgiKg43G+Yr+XdbvMsvVwmQaN4Pw+KpySGXK5vR7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kcC8Z5SUfweIC5seOtj75PorG92DMxhwnK12IH8Pr5Q=;
	b=wZ8YwGywUtc90X5YIo217WAcROajvx6h+tNifaytrs/7WCcajlGkUi/cSBjdTLJoVy9H
	 K7zpeLw11AwObj8vg6STt+I5T0abAW8uPT5Xf6BaMkief1u5kioUT2FcJvP5plcK7tkvY
	 574Nj2h6dFhNAaHkhkPGEbuwpxcmpTqSboosxXF+38hmLsmLeEUYt24eB3ULye28/JvWl
	 SpxJk9ylqy6KJDOUYc/B6g0xhvvgg1vUXBOLDU9zsZqX9rKQSnmhkTJohKjpH/3g3jtWB
	 rcHcJKAEEa4DDS16SnjJ1Ef7mN8kEXCAZshoGFrPVtq6acwTJGw/tSBp7gC1stFtfGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXLDVbaT;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2750606B4EF
	for <linux-tegra@vger.kernel.org>; Tue,  8 Dec 2026 19:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2750606B4EF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXLDVbaT
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5545be0390so7474366b.2
        for <linux-tegra@vger.kernel.org>; Tue, 08 Dec 2026 11:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756837; x=1797361637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kcC8Z5SUfweIC5seOtj75PorG92DMxhwnK12IH8Pr5Q=;
        b=nXLDVbaT9/MzrUoypHJUnf4cqKNvc4dqh6iaaiB2a7d611/YnNZWe+ls58PUxAv6cM
         LG/DpgdUL9clX/TJ3WqghEcfbomy/N/GLsnOHEuPSQwCEDhtJjHMIWDBQKaiRBwDe+SG
         3Okt8SSqG9j6m639MjwUPsjhTu9UAqsszQoAZGTp3kS2akz37iJQLdGxs4wYoIMppw0g
         WHZY1x1l4N9szXOhp5d+HDDqCSjUpZIc2OZTmUi/SK0dQjYpQOpeouMi+xCrdYrcmEJV
         L6L4eGM+IGboCesRq68nraTd1MeSXuh9O1Mu/Kv7I+6xGa/kHETSCfaJ3xDb7F/p6Csv
         ggZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756837; x=1797361637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kcC8Z5SUfweIC5seOtj75PorG92DMxhwnK12IH8Pr5Q=;
        b=pSiuaOvmdX/QqMCwn9D6n+j2inT6NLX8kKXIJkH03Wyg7olGyf751rtMin2pI7MtsI
         /IMoFF3U8LYbHwIblo0rhrFh20KRVvlWut5RLIB0hkkn+ludEBmr5LSjlBwoVHSGpvEv
         92EWyXUik2h/jjqoTlpFr+sKXnktixfFb1ugeJowQIksHQ0c9+FGXYKqWJ1gbO/gZr73
         6fxNHPxky1wLdDSdIGkP+7Pgxj25uW66oNhFHart1vybNvCHaMASWzK+D0jvKokm8Ccw
         ywK4whfWC2VtC8V+vsIlEoE9v1nYfeH5QX7vIlGQzq/mjtc5kmHcm/cPwoZ1fBx881q6
         umGg==
X-Forwarded-Encrypted: i=1; AL+hErGNrwaEn8RxwP6fGxNtJp6KJr6sHwcoXsS+kN0ClR8PiXDKb8mqqNJUhd8GGVxg3HLSFS+5rmyVF1SOEA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/W0xz+V4RK+jd03Df+PSV2ufvto5UW45qOWJq9NZg1Gj5RtamG
	iXej1fynxpmpwtgbzkc+Z1lg0Wp9YqtdiDqatueDh8yiEHhq52s15JxZ
X-Gm-Gg: AZFdTZcowxoxspRCEC8kB/TGriIhzXGpp3Tq5sqAOFZJ/1Xoi4Fps42gk3MbYwKwZGh
	dROVVVyhByZ/J37mLaxm8yw9JJID1s1njHdjXZov5Ao2zaLbKIlxaCsaEQbsxDmvSdaB4+vpAyj
	jWyx1PPvI81lVvJJ8zoqIeh0pPT3F14+B/kghBn3BrAEKnAdQ95i60+51Co01pVzz+dVsy8mw1F
	g0N+R7fcRKJaROPbBpMPC52HomMIkU0/nvmdWzORVDZVIRfWrkQjQrKBXXiMpaEG8TEUzPohjdl
	T9BhVFHXzfi4vKLjaLunDOZFFMjqQMOx4efuKSC2HFkFcb3u5sbRT3tCuSlDpj1MtknHZLRA8lk
	o6BiiHish6KEbwWEQ75NJkPNMqtcc3EuKUo1I0ypEsauFIphQ0bWqwkHR+3AdGPOOlbU7YTQghd
	0RnH9uVdcFk+Bnkoqz7eQVJPGH0q1pmZFQC/9kGMStXbjLXle3vsD1v14uCP8vK0AhiGhfu43TG
	D/OdzdG5Wz1HnCyAjUN14vMIVq5hy+YeRcU1oMwlbZoQqSYosj1hf8J6qw0Vput3jNQHDuXwBQ+
	Ac9mKn+74gUNfGxjLRwCA1cCyL36RXlwOy1PVp9sVGlhqbJBPoPrYuXAIHZmxGaM7zqdZxRD94i
	wqSZxLmtWWw==
X-Received: by 2002:a17:907:96a1:b0:c55:8c17:3784 with SMTP id a640c23a62f3a-c55961d3cb5mr37957166b.4.1796756836949;
        Tue, 08 Dec 2026 11:07:16 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:16 -0800 (PST)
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
Subject: [PATCH v3 06/16] media: tegra-video: Expose SoC stepwise frame size limits
Date: Tue,  8 Dec 2026 21:06:35 +0200
Message-ID: <20261208190645.69219-7-clamor95@gmail.com>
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

Add a const struct v4l2_frmsize_stepwise *framesize field to
struct tegra_vi_soc to define Tegra20 and Tegra210 frame size limits. This
will be needed for CSI/VIP and VI frame-related operations.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/media/platform/nvidia/tegra-video/tegra20.c  | 10 ++++++++++
 drivers/media/platform/nvidia/tegra-video/tegra210.c | 10 ++++++++++
 drivers/media/platform/nvidia/tegra-video/vi.h       |  2 ++
 3 files changed, 22 insertions(+)

diff --git a/drivers/media/platform/nvidia/tegra-video/tegra20.c b/drivers/media/platform/nvidia/tegra-video/tegra20.c
index cdadff98eae75..e2f808a0e51b2 100644
--- a/drivers/media/platform/nvidia/tegra-video/tegra20.c
+++ b/drivers/media/platform/nvidia/tegra-video/tegra20.c
@@ -809,6 +809,15 @@ static const struct tegra_vi_ops tegra20_vi_ops = {
 	.vi_stop_streaming = tegra20_vi_stop_streaming,
 };
 
+static const struct v4l2_frmsize_stepwise tegra20_video_framesize = {
+	.min_width = TEGRA20_MIN_WIDTH,
+	.max_width = TEGRA20_MAX_WIDTH,
+	.step_width = 2,
+	.min_height = TEGRA20_MIN_HEIGHT,
+	.max_height = TEGRA20_MAX_HEIGHT,
+	.step_height = 2,
+};
+
 #define TEGRA20_VIDEO_FMT(DATA_TYPE, BIT_WIDTH, MBUS_CODE, BPP, FOURCC)	\
 {									\
 	.img_dt		= TEGRA_IMAGE_DT_##DATA_TYPE,			\
@@ -850,6 +859,7 @@ const struct tegra_vi_soc tegra20_vi_soc = {
 	.nformats = ARRAY_SIZE(tegra20_video_formats),
 	.default_video_format = &tegra20_video_formats[0],
 	.ops = &tegra20_vi_ops,
+	.framesize = &tegra20_video_framesize,
 	.hw_revision = 1,
 	.vi_max_channels = 2, /* TEGRA_VI_OUT_1 and TEGRA_VI_OUT_2 */
 	.vi_max_clk_hz = 450000000,
diff --git a/drivers/media/platform/nvidia/tegra-video/tegra210.c b/drivers/media/platform/nvidia/tegra-video/tegra210.c
index 82d054c9c34c5..6501229bb74bc 100644
--- a/drivers/media/platform/nvidia/tegra-video/tegra210.c
+++ b/drivers/media/platform/nvidia/tegra-video/tegra210.c
@@ -705,6 +705,15 @@ static void tegra210_vi_stop_streaming(struct vb2_queue *vq)
 	video_device_pipeline_stop(&chan->video);
 }
 
+static const struct v4l2_frmsize_stepwise tegra210_video_framesize = {
+	.min_width = TEGRA210_MIN_WIDTH,
+	.max_width = TEGRA210_MAX_WIDTH,
+	.step_width = 2,
+	.min_height = TEGRA210_MIN_HEIGHT,
+	.max_height = TEGRA210_MAX_HEIGHT,
+	.step_height = 2,
+};
+
 /*
  * Tegra210 VI Pixel memory format enum.
  * These format enum value gets programmed into corresponding Tegra VI
@@ -815,6 +824,7 @@ const struct tegra_vi_soc tegra210_vi_soc = {
 	.video_formats = tegra210_video_formats,
 	.nformats = ARRAY_SIZE(tegra210_video_formats),
 	.ops = &tegra210_vi_ops,
+	.framesize = &tegra210_video_framesize,
 	.hw_revision = 3,
 	.vi_max_channels = 6,
 #if IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG)
diff --git a/drivers/media/platform/nvidia/tegra-video/vi.h b/drivers/media/platform/nvidia/tegra-video/vi.h
index 46328e488aa38..8788a88b9528f 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.h
+++ b/drivers/media/platform/nvidia/tegra-video/vi.h
@@ -71,6 +71,7 @@ struct tegra_vi_ops {
  * @nformats: total video formats
  * @default_video_format: default video format (pointer to a @video_formats item)
  * @ops: vi operations
+ * @framesize: frame size limitations
  * @hw_revision: VI hw_revision
  * @vi_max_channels: supported max streaming channels
  * @vi_max_clk_hz: VI clock max frequency
@@ -81,6 +82,7 @@ struct tegra_vi_soc {
 	const unsigned int nformats;
 	const struct tegra_video_format *default_video_format;
 	const struct tegra_vi_ops *ops;
+	const struct v4l2_frmsize_stepwise *framesize;
 	u32 hw_revision;
 	unsigned int vi_max_channels;
 	unsigned int vi_max_clk_hz;
-- 
2.53.0

